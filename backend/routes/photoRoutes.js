const router = require('express').Router();
const { verifyToken } = require('../middleware/authMiddleware');
const c = require('../controllers/photoController');

router.get('/:type/:id', verifyToken, c.getPhoto);

module.exports = router;
