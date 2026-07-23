const express = require('express');
const router = express.Router();
const playlistController = require('../controllers/playlistController');
const authMiddleware = require('../middlewares/authMiddleware');
const { requireLifetimeAccess } = require('../middlewares/roleMiddleware');
const validateRequest = require('../middlewares/validateRequest');
const { createPlaylistSchema } = require('../utils/validators/playlistValidators');

// POST /api/playlists
// Guru berlisensi (atau superadmin) bisa bikin playlist
router.post(
  '/', 
  authMiddleware, 
  requireLifetimeAccess, 
  validateRequest(createPlaylistSchema), 
  playlistController.createPlaylist
);

// GET /api/playlists/today
// Mengambil playlist untuk hari ini (digunakan IFP kiosk & Dashboard)
router.get(
  '/today', 
  authMiddleware, 
  requireLifetimeAccess, 
  playlistController.getPlaylistsToday
);

module.exports = router;
