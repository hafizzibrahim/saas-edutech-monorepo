// TODO: Implementasi AWS SDK v3 untuk Cloudflare R2
// const { S3Client, PutObjectCommand } = require("@aws-sdk/client-s3");
// const crypto = require('crypto');

/**
 * Mengunggah file buffer ke R2 / S3 dan mengembalikan URL publik.
 * Saat ini dijalankan dalam DUMMY MODE sesuai instruksi.
 * 
 * @param {Object} file - Objek file dari multer (berisi buffer, originalname, mimetype)
 * @returns {Promise<string>} URL dari file yang diupload
 */
const uploadToR2 = async (file) => {
  // === DUMMY IMPLEMENTATION ===
  console.log(`[DUMMY UPLOAD] Memproses file: ${file.originalname}`);
  
  // Simulasi delay jaringan (500ms)
  await new Promise(resolve => setTimeout(resolve, 500));
  
  // Return dummy URL
  const dummyFileName = Date.now() + '-' + file.originalname.replace(/\\s+/g, '-');
  const dummyUrl = `https://dummy-r2-bucket.cloudflarestorage.com/uploads/${dummyFileName}`;
  
  return dummyUrl;

  // === REAL IMPLEMENTATION (UNCOMMENT LATER) ===
  /*
  const s3 = new S3Client({
    region: "auto",
    endpoint: process.env.R2_ENDPOINT,
    credentials: {
      accessKeyId: process.env.R2_ACCESS_KEY_ID,
      secretAccessKey: process.env.R2_SECRET_ACCESS_KEY,
    },
  });

  const fileName = `${Date.now()}-${crypto.randomBytes(4).toString('hex')}-${file.originalname}`;
  
  const command = new PutObjectCommand({
    Bucket: process.env.R2_BUCKET_NAME,
    Key: `materials/${fileName}`,
    Body: file.buffer,
    ContentType: file.mimetype,
    // ACL: 'public-read' // Tergantung setting bucket
  });

  await s3.send(command);
  
  // Asumsi bucket R2 dikonfigurasi untuk public access atau dipasangkan dengan custom domain Cloudflare
  // Jika pakai custom domain: return `https://assets.saasedtech.com/materials/${fileName}`
  return `${process.env.R2_ENDPOINT}/${process.env.R2_BUCKET_NAME}/materials/${fileName}`;
  */
};

module.exports = { uploadToR2 };
