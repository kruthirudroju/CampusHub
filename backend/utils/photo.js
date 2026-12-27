const pool = require('../config/db');

const MAX_BYTES = 600 * 1024;

/** undefined/empty -> null (photo is optional). Bad input -> false. */
function parsePhoto(dataUrl) {
  if (!dataUrl) return null;
  const m = /^data:image\/jpeg;base64,([A-Za-z0-9+/=]+)$/.exec(String(dataUrl));
  if (!m) return false;
  const buf = Buffer.from(m[1], 'base64');
  const isJpeg = buf.length > 3 && buf[0] === 0xff && buf[1] === 0xd8 && buf[2] === 0xff;
  return isJpeg && buf.length <= MAX_BYTES ? buf : false;
}

const savePhoto = (db, type, id, buf) =>
  db.query('INSERT INTO item_photos (entity_type, entity_id, data) VALUES (?,?,?)', [type, id, buf]);

/** Inserts the record and its optional photo together, or neither. */
async function insertWithPhoto(sql, params, type, photo) {
  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();
    const [result] = await conn.query(sql, params);
    if (photo) await savePhoto(conn, type, result.insertId, photo);
    await conn.commit();
    return result;
  } catch (err) {
    await conn.rollback();
    throw err;
  } finally {
    conn.release();
  }
}

const hasPhoto = (type, alias) =>
  `EXISTS(SELECT 1 FROM item_photos p WHERE p.entity_type='${type}' AND p.entity_id=${alias}.id) AS has_photo`;

module.exports = { parsePhoto, insertWithPhoto, hasPhoto };
