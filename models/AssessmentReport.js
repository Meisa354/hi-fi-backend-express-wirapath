const { DataTypes } = require('sequelize');
const sequelize = require('../config/db');
const User = require('./User');

const AssessmentReport = sequelize.define('AssessmentReport', {
  id: { 
    type: DataTypes.INTEGER, 
    primaryKey: true, 
    autoIncrement: true,
    field: 'report_id'
  },
  userId: { 
    type: DataTypes.INTEGER, 
    field: 'user_id' 
  },
  overallScore: { 
    type: DataTypes.INTEGER, 
    field: 'overall_score' 
  },
  mcqAccuracyPct: { 
    type: DataTypes.INTEGER, 
    field: 'mcq_accuracy_pct' 
  },
  taskCompletionPct: { 
    type: DataTypes.INTEGER, 
    field: 'task_completion_pct' 
  },
  completionTimeSec: { 
    type: DataTypes.INTEGER, 
    field: 'completion_time_sec' 
  }
}, { 
  tableName: 'assessment_reports', 
  timestamps: false 
});

// Relasi
User.hasMany(AssessmentReport, { foreignKey: 'user_id' });
AssessmentReport.belongsTo(User, { foreignKey: 'user_id' });

module.exports = AssessmentReport;