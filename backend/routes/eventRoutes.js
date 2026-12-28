const router = require('express').Router();
const { verifyToken, requireRole } = require('../middleware/authMiddleware');
const c = require('../controllers/eventController');

router.get('/', verifyToken, c.listEvents);
router.post('/', verifyToken, requireRole('admin', 'faculty'), c.createEvent);
router.delete('/:eventId', verifyToken, requireRole('admin', 'faculty'), c.deleteEvent);
router.post('/:eventId/register', verifyToken, c.register);
router.delete('/:eventId/register', verifyToken, c.unregister);
const k = require('../controllers/checkinController');
router.get('/:eventId/pass', verifyToken, k.getPass);
router.get('/:eventId/attendance', verifyToken, requireRole('admin', 'faculty'), k.attendance);
router.get('/:eventId/attendance.xlsx', verifyToken, requireRole('admin', 'faculty'), k.exportAttendance);
router.post('/:eventId/checkin', verifyToken, requireRole('admin', 'faculty'), k.checkIn);

module.exports = router;
