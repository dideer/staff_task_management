const db = require('../config/db');

exports.getUserTasks = (req, res) => {
  db.query('SELECT * FROM tasks WHERE user_id = ?', [req.params.userId], (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
};

exports.getAllTasks = (req, res) => {
  db.query(
    'SELECT tasks.id, tasks.title, tasks.is_done, tasks.user_id, users.name FROM tasks JOIN users ON tasks.user_id = users.id',
    (err, results) => {
      if (err) return res.status(500).json({ error: err.message });
      res.json(results);
    }
  );
};

exports.createTask = (req, res) => {
  const { title, user_id } = req.body;
  db.query('INSERT INTO tasks (title, user_id) VALUES (?, ?)', [title, user_id], (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ id: result.insertId, title, user_id, is_done: 0 });
  });
};

exports.updateTask = (req, res) => {
  const { is_done } = req.body;
  db.query('UPDATE tasks SET is_done = ? WHERE id = ?', [is_done, req.params.id], (err) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ success: true });
  });
};

exports.deleteTask = (req, res) => {
  db.query('DELETE FROM tasks WHERE id = ?', [req.params.id], (err) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json({ success: true });
  });
};