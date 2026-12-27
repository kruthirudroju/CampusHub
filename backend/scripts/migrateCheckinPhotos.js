const pool = require('../config/db');

(async () => {
  await pool.query(`CREATE TABLE IF NOT EXISTS item_photos (
    entity_type VARCHAR(20) NOT NULL,
    entity_id INT NOT NULL,
    data MEDIUMBLOB NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (entity_type, entity_id))`);
  await pool.query(`CREATE TABLE IF NOT EXISTS event_attendance (
    registration_id INT PRIMARY KEY,
    checked_in_by INT NOT NULL,
    checked_in_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)`);
  // The app offers "Reject", but the column did not allow it.
  await pool.query(`ALTER TABLE maintenance_requests MODIFY status
    ENUM('Pending','In Progress','Completed','Rejected') DEFAULT 'Pending'`);
  console.log('Migration complete');
  await pool.end();
})().catch((err) => { console.error(err); process.exit(1); });
