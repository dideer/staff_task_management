const express = require('express');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());

app.use('/', require('./routes/auth.routes'));
app.use('/users', require('./routes/user.routes'));
app.use('/tasks', require('./routes/task.routes'));

app.listen(3000, () => console.log('API running on http://localhost:3000'));