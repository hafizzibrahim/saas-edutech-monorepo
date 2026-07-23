const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const PlaylistItem = sequelize.define('PlaylistItem', {
  id: {
    type: DataTypes.UUID,
    defaultValue: DataTypes.UUIDV4,
    primaryKey: true,
  },
  playlist_id: {
    type: DataTypes.UUID,
    allowNull: false,
  },
  material_id: {
    type: DataTypes.UUID,
    allowNull: false,
  },
  order_index: {
    type: DataTypes.INTEGER,
    allowNull: false,
    defaultValue: 0,
  },
}, {
  tableName: 'Playlist_Items',
  timestamps: true,
});

module.exports = PlaylistItem;
