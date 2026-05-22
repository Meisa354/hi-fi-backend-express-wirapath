const { DataTypes } = require('sequelize');
const sequelize = require('../config/db');
const User = require('./User');

const Skill = sequelize.define('Skill', {
  id: {
    type: DataTypes.INTEGER,
    autoIncrement: true,
    primaryKey: true,
    field: 'skill_id'
  },
  name: {
    type: DataTypes.STRING,
    allowNull: false,
    field: 'skill_name'
  },
  group: {
    type: DataTypes.STRING,
    field: 'skill_group'
  }
}, {
  tableName: 'skills',
  timestamps: false,
});

const UserSkill = sequelize.define('UserSkill', {
  id: { 
    type: DataTypes.INTEGER, 
    primaryKey: true, 
    autoIncrement: true,
    field: 'user_skill_id' // Pastikan ini sesuai dengan Primary Key di SQL Anda
  },
  userId: { 
    type: DataTypes.INTEGER, 
    field: 'user_id' 
  },
  skillId: { 
    type: DataTypes.INTEGER, 
    field: 'skill_id' 
  },
  masteryLevel: { 
    type: DataTypes.INTEGER, 
    field: 'mastery_level_pct' 
  },
  marketDemand: { 
    type: DataTypes.INTEGER, 
    field: 'market_demand_pct' 
  }
}, {
  tableName: 'user_skills',
  timestamps: false
});

// Relasi Many-to-Many
User.belongsToMany(Skill, { through: UserSkill, foreignKey: 'user_id', otherKey: 'skill_id' });
Skill.belongsToMany(User, { through: UserSkill, foreignKey: 'skill_id', otherKey: 'user_id' });

module.exports = { Skill, UserSkill };