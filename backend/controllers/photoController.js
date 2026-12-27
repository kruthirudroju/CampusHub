const pool = require('../config/db');

const TABLES = { lostfound: 'lost_found_items', maintenance: 'maintenance_requests' };

/** GET /api/photos/:type/:id */
exports.getPhoto = async (req, res) => {
  try {
    const { type, id } = req.params;
    if (!Object.hasOwn(TABLES, type)) return res.status(404).json({ message: 'Photo not found' });

    const [rows] = await pool.query(
      `SELECT p.data, t.reported_by FROM item_photos p JOIN ${TABLES[type]} t ON t.id = p.entity_id
       WHERE p.entity_type = ? AND p.entity_id = ? AND t.institution_id = ?`,
      [type, id, req.user.institutionId]
    );
    // Maintenance photos are private to the reporter and admins.
    const allowed = rows.length &&
      (type === 'lostfound' || req.user.role === 'admin' || rows[0].reported_by === req.user.id);
    if (!allowed) return res.status(404).json({ message: 'Photo not found' });

    res.type('image/jpeg').set('Cache-Control', 'private, max-age=3600').send(rows[0].data);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Could not load the photo' });
  }
};
