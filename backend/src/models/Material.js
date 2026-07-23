const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Material = sequelize.define('Material', {
  id: {
    type: DataTypes.UUID,
    defaultValue: DataTypes.UUIDV4,
    primaryKey: true,
  },
  title: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  description: {
    type: DataTypes.TEXT,
    allowNull: true,
  },
  type: {
    type: DataTypes.ENUM('game', 'lesson'),
    allowNull: false,
  },
  asset_url: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  grade_level: {
    type: DataTypes.INTEGER,
    allowNull: false,
  },
}, {
  tableName: 'Materials',
  timestamps: true,
});

module.exports = Material;
