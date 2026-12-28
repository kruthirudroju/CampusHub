const fs = require('fs');
const path = require('path');
const pool = require('../config/db');

(async () => {
  const lines = fs.readFileSync(path.join(__dirname, '../data/students.csv'), 'utf8')
    .replace(/^\uFEFF/, '').split(/\r?\n/).filter((l) => l.trim());
  const header = lines.shift().split(',').map((h) => h.trim());
  const roll = header.indexOf('Roll No');
  const email = header.indexOf('Email Id');
  if (roll < 0 || email < 0) throw new Error('students.csv needs "Roll No" and "Email Id" columns');

  let updated = 0;
  for (const line of lines) {
    const cells = line.split(',').map((c) => c.trim());
    if (!cells[roll] || !cells[email]) continue;
    const [result] = await pool.query(
      `UPDATE users SET roll_number = ?
       WHERE LOWER(email) = ? AND role = 'student' AND (roll_number IS NULL OR roll_number = '')`,
      [cells[roll], cells[email].toLowerCase()]
    );
    updated += result.affectedRows;
  }
  console.log(`Filled in ${updated} roll numbers`);
  await pool.end();
})().catch((err) => { console.error(err.message); process.exit(1); });
