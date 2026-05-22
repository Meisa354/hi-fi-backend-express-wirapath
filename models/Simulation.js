const { DataTypes } = require('sequelize');
const sequelize = require('../config/db');
// KOREKSI: Impor model User agar relasi bisa berjalan
const User = require('./User'); 

const SimulationSession = sequelize.define('SimulationSession', {
  id: {
    type: DataTypes.INTEGER,
    autoIncrement: true,
    primaryKey: true,
    field: 'session_id'
  },
  userId: {
    type: DataTypes.INTEGER,
    field: 'user_id'
  },
  jobPositionId: {
    type: DataTypes.INTEGER,
    field: 'job_position_id'
  },
  simulationType: {
    type: DataTypes.ENUM('Recruiter', 'Salary', 'Jobdesk'),
    field: 'simulation_type'
  },
  status: {
    type: DataTypes.ENUM('active', 'completed'),
    field: 'status'
  },
  createdAt: {
    type: DataTypes.DATE,
    field: 'created_at',
    defaultValue: DataTypes.NOW
  }
}, {
  tableName: 'simulation_sessions',
  timestamps: false
});

const ChatLog = sequelize.define('ChatLog', {
  id: {
    type: DataTypes.INTEGER,
    autoIncrement: true,
    primaryKey: true,
    field: 'chat_logs_id'
  },
  sessionId: {
    type: DataTypes.INTEGER,
    field: 'session_id'
  },
  sender: {
    type: DataTypes.ENUM('bot', 'user'),
    field: 'sender'
  },
  message: {
    type: DataTypes.TEXT,
    field: 'message_content'
  },
  createdAt: {
    type: DataTypes.DATE,
    field: 'created_at',
    defaultValue: DataTypes.NOW
  }
}, {
  tableName: 'chat_logs',
  timestamps: false
});

// Relasi SimulationSession ke ChatLog
SimulationSession.hasMany(ChatLog, { foreignKey: 'session_id' });
ChatLog.belongsTo(SimulationSession, { foreignKey: 'session_id' });

// Relasi User ke SimulationSession
User.hasMany(SimulationSession, { foreignKey: 'user_id' });
SimulationSession.belongsTo(User, { foreignKey: 'user_id' });

module.exports = { SimulationSession, ChatLog };