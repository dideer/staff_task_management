const router = require('express').Router();
const controller = require('../controllers/task.controller');

router.get('/', controller.getAllTasks);
router.get('/:userId', controller.getUserTasks);
router.post('/', controller.createTask);
router.put('/:id', controller.updateTask);
router.delete('/:id', controller.deleteTask);

module.exports = router;