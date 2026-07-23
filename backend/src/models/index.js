const sequelize = require('../config/database');
const User = require('./User');
const Material = require('./Material');
const Playlist = require('./Playlist');
const PlaylistItem = require('./PlaylistItem');

// Define Relations

// User (1) - (N) Playlist
User.hasMany(Playlist, {
  foreignKey: 'user_id',
  onDelete: 'CASCADE',
});
Playlist.belongsTo(User, {
  foreignKey: 'user_id',
});

// Playlist (1) - (N) PlaylistItem
Playlist.hasMany(PlaylistItem, {
  foreignKey: 'playlist_id',
  onDelete: 'CASCADE',
});
PlaylistItem.belongsTo(Playlist, {
  foreignKey: 'playlist_id',
});

// Material (1) - (N) PlaylistItem
Material.hasMany(PlaylistItem, {
  foreignKey: 'material_id',
  onDelete: 'CASCADE',
});
PlaylistItem.belongsTo(Material, {
  foreignKey: 'material_id',
});

module.exports = {
  sequelize,
  User,
  Material,
  Playlist,
  PlaylistItem,
};
