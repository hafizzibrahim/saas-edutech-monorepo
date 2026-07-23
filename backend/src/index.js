const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');
const errorHandler = require('./middlewares/errorHandler');

dotenv.config();

const app = express();
const port = process.env.PORT || 3000;

const authRoutes = require('./routes/authRoutes');
const materialRoutes = require('./routes/materialRoutes');
const playlistRoutes = require('./routes/playlistRoutes');

// Middlewares
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// API Routes
app.use('/api/auth', authRoutes);
app.use('/api/materials', materialRoutes);
app.use('/api/playlists', playlistRoutes);

// System Route
app.get('/api/system/app-version', (req, res) => {
  res.json({
    success: true,
    message: 'App version retrieved',
    data: {
      version: '1.0.0',
    },
  });
});


// Global Error Handler
app.use(errorHandler);

app.listen(port, () => {
  console.log(`Server running on port ${port}`);
});
