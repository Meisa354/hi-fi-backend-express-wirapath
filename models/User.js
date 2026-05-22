const { DataTypes } = require('sequelize');
const sequelize = require('../config/db');

const User = sequelize.define('User', {
  id: {
    type: DataTypes.INTEGER,
    autoIncrement: true,
    primaryKey: true,
    field: 'user_id' // Sesuai SQL
  },
  name: {
    type: DataTypes.STRING(100),
    allowNull: false,
    field: 'name' // Sesuai SQL
  },
  email: {
    type: DataTypes.STRING(100),
    allowNull: false,
    unique: true,
    field: 'email' // Sesuai SQL
  },
  major: {
    type: DataTypes.STRING(50),
    allowNull: true,
    field: 'major' // Sesuai SQL
  },
  semester: {
    type: DataTypes.INTEGER,
    allowNull: true,
    field: 'semester' // Sesuai SQL
  }
}, {
  tableName: 'users',
  timestamps: false, // Di SQL hanya ada kolom created_at, tidak ada updated_at
});

module.exports = User;