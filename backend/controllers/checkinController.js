const jwt = require('jsonwebtoken');
const pool = require('../config/db');
const { recordAudit } = require('../utils/audit');

// A separate key, so a QR pass can never be used as a login token.
const secret = () => `${process.env.JWT_SECRET}:checkin`;

/** The event, only if this user may run its check-in desk. */
async function managedEvent(req) {
  const [rows] = await pool.query('SELECT * FROM events WHERE id = ? AND institution_id = ?',
    [req.params.eventId, req.user.institutionId]);
  const ev = rows[0];
  return ev && (req.user.role === 'admin' || ev.created_by === req.user.id) ? ev : null;
}

/** GET /api/events/:eventId/pass */
exports.getPass = async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT r.id, a.checked_in_at FROM event_registrations r
       JOIN events e ON e.id = r.event_id
       LEFT JOIN event_attendance a ON a.registration_id = r.id
       WHERE r.event_id = ? AND r.user_id = ? AND e.institution_id = ?`,
      [req.params.eventId, req.user.id, req.user.institutionId]
    );
    if (!rows.length) return res.status(404).json({ message: 'You are not registered for this event' });
    const code = jwt.sign({ reg: rows[0].id }, secret(), { noTimestamp: true });
    res.json({ code, checkedInAt: rows[0].checked_in_at });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Could not load your pass' });
  }
};

/** POST /api/events/:eventId/checkin  { code } */
exports.checkIn = async (req, res) => {
  try {
    const ev = await managedEvent(req);
    if (!ev) return res.status(403).json({ message: 'You cannot check people in for this event' });

    let reg;
    try { reg = jwt.verify(String(req.body.code || ''), secret()).reg; }
    catch { return res.status(400).json({ message: 'This is not a valid CampusHub pass' }); }

    const [rows] = await pool.query(
      `SELECT u.name, u.roll_number, u.department, u.email FROM event_registrations r JOIN users u ON u.id = r.user_id
       WHERE r.id = ? AND r.event_id = ?`, [reg, ev.id]);
    if (!rows.length) return res.status(404).json({ message: 'This pass is for another event or was cancelled' });

    try {
      await pool.query('INSERT INTO event_attendance (registration_id, checked_in_by) VALUES (?,?)',
        [reg, req.user.id]);
    } catch (err) {
      if (err.code === 'ER_DUP_ENTRY') return res.status(409).json({ message: `${rows[0].name} is already checked in` });
      throw err;
    }

    await recordAudit(req, {
      action: 'UPDATE', entityType: 'event_registration', entityId: ev.id,
      summary: `${req.user.name} checked ${rows[0].name} in to "${ev.title}"`
    });
    res.json({ message: `${rows[0].name} checked in`, student: rows[0] });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Could not check in' });
  }
};

/** GET /api/events/:eventId/attendance */
exports.attendance = async (req, res) => {
  try {
    const ev = await managedEvent(req);
    if (!ev) return res.status(403).json({ message: 'You cannot view attendance for this event' });
    const [rows] = await pool.query(
      `SELECT u.name, u.roll_number, u.department, u.email, a.checked_in_at FROM event_registrations r
       JOIN users u ON u.id = r.user_id
       LEFT JOIN event_attendance a ON a.registration_id = r.id
       WHERE r.event_id = ? ORDER BY u.name`, [ev.id]);
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Could not load attendance' });
  }
};

/** GET /api/events/:eventId/attendance.xlsx -- checked-in students only */
exports.exportAttendance = async (req, res) => {
  try {
    const ev = await managedEvent(req);
    if (!ev) return res.status(403).json({ message: 'You cannot download attendance for this event' });
    const [rows] = await pool.query(
      `SELECT u.roll_number, u.name, u.department, u.email, a.checked_in_at
       FROM event_attendance a
       JOIN event_registrations r ON r.id = a.registration_id
       JOIN users u ON u.id = r.user_id
       WHERE r.event_id = ? ORDER BY u.roll_number, u.name`, [ev.id]);

    const ExcelJS = require('exceljs');
    const wb = new ExcelJS.Workbook();
    const ws = wb.addWorksheet('Attendance');
    ws.columns = [
      { header: 'Roll No', key: 'roll_number', width: 16 },
      { header: 'Name', key: 'name', width: 30 },
      { header: 'Department', key: 'department', width: 18 },
      { header: 'Email', key: 'email', width: 36 },
      { header: 'Checked in at', key: 'checked_in_at', width: 24 }
    ];
    ws.getRow(1).font = { bold: true };
    for (const r of rows) {
      ws.addRow({ ...r, checked_in_at: new Date(r.checked_in_at).toLocaleString('en-IN', { timeZone: 'Asia/Kolkata' }) });
    }

    res.setHeader('Content-Type', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    res.setHeader('Content-Disposition', `attachment; filename="attendance-event-${ev.id}.xlsx"`);
    await wb.xlsx.write(res);
    res.end();
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Could not build the Excel file' });
  }
};
