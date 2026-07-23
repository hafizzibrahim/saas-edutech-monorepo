const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const User = sequelize.define('User', {
  id: {
    type: DataTypes.UUID,
    defaultValue: DataTypes.UUIDV4,
    primaryKey: true,
  },
  name: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  email: {
    type: DataTypes.STRING,
    allowNull: false,
    unique: true,
  },
  password_hash: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  role: {
    type: DataTypes.ENUM('superadmin', 'teacher'),
    allowNull: false,
  },
  has_lifetime_access: {
    type: DataTypes.BOOLEAN,
    defaultValue: false,
  },
  purchase_date: {
    type: DataTypes.DATE,
    allowNull: true,
  },
  pin: {
    type: DataTypes.STRING(6),
    allowNull: true,
  },
  pin_expires_at: {
    type: DataTypes.DATE,
    allowNull: true,
  },
}, {
  tableName: 'Users',
  timestamps: true,
});

module.exports = User;
