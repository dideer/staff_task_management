const db = require('../config/db');

exports.getStaff = (req, res) => {
  db.query("SELECT id, name, email FROM users WHERE role = 'staff'", (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
};