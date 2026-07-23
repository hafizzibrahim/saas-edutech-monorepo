const multer = require('multer');

// Gunakan memory storage agar file tersedia sebagai buffer
// sebelum diupload ke R2 / S3.
const storage = multer.memoryStorage();

// Filter opsional untuk membatasi jenis file (misal hanya gambar/video)
const fileFilter = (req, file, cb) => {
  // Terima semua untuk MVP, bisa difilter nanti
  cb(null, true);
};

// Batas ukuran file (misal 50MB)
const limits = {
  fileSize: 50 * 1024 * 1024,
};

const upload = multer({
  storage,
  fileFilter,
  limits,
});

module.exports = upload;
