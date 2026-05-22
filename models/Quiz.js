const { DataTypes } = require('sequelize');
const sequelize = require('../config/db');

const Question = sequelize.define('Question', {
  id: {
    type: DataTypes.INTEGER,
    autoIncrement: true,
    primaryKey: true,
    field: 'question_id' // Sesuai dengan SQL
  },
  categoryId: {
    type: DataTypes.INTEGER,
    field: 'category_id' // Sesuai dengan SQL
  },
  questionType: {
    type: DataTypes.ENUM('multiple_choice', 'essay', 'file_upload'),
    field: 'question_type' // Sesuai dengan SQL
  },
  text: {
    type: DataTypes.TEXT,
    allowNull: false,
    field: 'question_text' // Sesuai dengan SQL
  },
}, {
  tableName: 'questions',
  timestamps: false, // Di SQL Anda tidak ada kolom created_at/updated_at untuk tabel ini
});

const QuestionOption = sequelize.define('QuestionOption', {
  id: {
    type: DataTypes.INTEGER,
    autoIncrement: true,
    primaryKey: true,
    field: 'question_options_id' // Sesuai dengan SQL
  },
  questionId: {
    type: DataTypes.INTEGER,
    field: 'question_id' // Sesuai dengan SQL
  },
  text: {
    type: DataTypes.TEXT,
    field: 'option_text' // Sesuai dengan SQL
  },
  isCorrect: {
    type: DataTypes.BOOLEAN,
    defaultValue: false,
    field: 'is_correct' // Sesuai dengan SQL
  }
}, {
  tableName: 'question_options',
  timestamps: false, // Di SQL Anda tidak ada kolom created_at/updated_at untuk tabel ini
});

// Relasi
Question.hasMany(QuestionOption, { foreignKey: 'question_id' });
QuestionOption.belongsTo(Question, { foreignKey: 'question_id' });

module.exports = { Question, QuestionOption };