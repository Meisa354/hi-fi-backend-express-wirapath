const express = require('express');
const router = express.Router();
const simulationController = require('../controllers/simulationController');

router.post('/start', simulationController.startSession);
router.get('/:sessionId/details', simulationController.getSessionDetails);
router.get('/:sessionId/chats', simulationController.getChatHistory);
router.post('/:sessionId/chats', simulationController.sendMessage);

module.exports = router;
