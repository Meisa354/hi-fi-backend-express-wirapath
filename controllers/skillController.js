const { Skill, UserSkill } = require('../models/Skill');
const User = require('../models/User');

exports.getAllSkills = async (req, res) => {
  try {
    const skills = await Skill.findAll();
    res.status(200).json({ success: true, data: skills });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

exports.getUserSkills = async (req, res) => {
  try {
    const { userId } = req.params;
    const user = await User.findByPk(userId, {
      include: [{ 
        model: Skill, 
        through: { attributes: ['masteryLevel', 'marketDemand'] }
      }]
    });
    
    if (!user) {
      return res.status(404).json({ success: false, message: "User tidak ditemukan" });
    }

    res.status(200).json({ success: true, data: user.Skills });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

exports.updateUserSkill = async (req, res) => {
  try {
    const { userId } = req.params;
    const { skillId, masteryLevel, marketDemand } = req.body;

    const [userSkill, created] = await UserSkill.findOrCreate({
      where: { userId: userId, skillId: skillId }, 
      defaults: { 
        masteryLevel: masteryLevel, 
        marketDemand: marketDemand 
      }
    });

    if (!created) {
      userSkill.masteryLevel = masteryLevel;
      userSkill.marketDemand = marketDemand;
      await userSkill.save();
    }

    res.status(200).json({ success: true, data: userSkill });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};