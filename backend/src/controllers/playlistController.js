const { Playlist, PlaylistItem, Material } = require('../models');

// 1. Buat Playlist Baru
const createPlaylist = async (req, res, next) => {
  try {
    const user_id = req.user.id;
    const { title, date, material_ids } = req.body;

    // Create the main Playlist record
    const playlist = await Playlist.create({
      user_id,
      title,
      date,
    });

    // Create Pivot records in Playlist_Items
    // Order matters, so we use the array index for `order_index`
    const playlistItemsData = material_ids.map((material_id, index) => ({
      playlist_id: playlist.id,
      material_id,
      order_index: index,
    }));

    await PlaylistItem.bulkCreate(playlistItemsData);

    res.status(201).json({
      success: true,
      message: 'Playlist berhasil dibuat',
      data: playlist,
    });
  } catch (error) {
    next(error);
  }
};

// 2. Ambil Playlist Hari Ini (Berdasarkan Date di Server / IFP)
const getPlaylistsToday = async (req, res, next) => {
  try {
    const user_id = req.user.id;
    
    // Get YYYY-MM-DD for today
    const today = new Date().toISOString().split('T')[0];

    const playlists = await Playlist.findAll({
      where: {
        user_id,
        date: today,
      },
      include: [
        {
          model: PlaylistItem,
          include: [Material], // Also load the Material details
        }
      ],
      order: [
        [PlaylistItem, 'order_index', 'ASC'] // Return materials in the correct order
      ]
    });

    res.json({
      success: true,
      message: 'Playlist hari ini berhasil diambil',
      data: playlists,
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  createPlaylist,
  getPlaylistsToday,
};
