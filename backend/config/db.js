
const mysql = require('mysql2/promise');
require('dotenv').config();

const pool = mysql.createPool({
  host: process.env.DB_HOST,
  port: process.env.DB_PORT || 4000,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,

  ssl: ['localhost', '127.0.0.1'].includes(process.env.DB_HOST) ? undefined : {
    ca: require('fs').readFileSync(
      process.env.NODE_ENV === 'production'
        ? '/etc/secrets/isrgrootx1.pem'
        : require('path').join(__dirname, '../../isrgrootx1.pem')
    ),
    minVersion: 'TLSv1.2',
    rejectUnauthorized: true
  },
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,

  dateStrings: ['DATE'],
  timezone: 'local'
});

module.exports = pool;
