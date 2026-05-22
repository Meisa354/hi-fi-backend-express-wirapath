const express = require('express');
const router = express.Router();
const skillController = require('../controllers/skillController');

// Pastikan rute ini ada dan sesuai dengan URL di Thunder Client
router.get('/', skillController.getAllSkills);
router.get('/user/:userId', skillController.getUserSkills);
router.put('/user/:userId', skillController.updateUserSkill);

module.exports = router;