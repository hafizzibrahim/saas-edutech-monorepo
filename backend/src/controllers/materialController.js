const { Op } = require('sequelize');
const { Material } = require('../models');
const { uploadToR2 } = require('../utils/r2Uploader');

// 1. Ambil daftar materi (Pagination & Search)
const getMaterials = async (req, res, next) => {
  try {
    const page = parseInt(req.query.page) || 1;
    const limit = parseInt(req.query.limit) || 20;
    const search = req.query.search || '';
    const offset = (page - 1) * limit;

    // Filter by search keyword on title
    const whereClause = search ? {
      title: {
        [Op.iLike]: `%${search}%`,
      }
    } : {};

    const { count, rows } = await Material.findAndCountAll({
      where: whereClause,
      limit,
      offset,
      order: [['createdAt', 'DESC']],
    });

    res.json({
      success: true,
      message: 'Data materials berhasil diambil',
      data: rows,
      meta: {
        total_items: count,
        total_pages: Math.ceil(count / limit),
        current_page: page,
        limit,
      },
    });
  } catch (error) {
    next(error);
  }
};

// 2. Upload materi baru (Khusus Superadmin)
const createMaterial = async (req, res, next) => {
  try {
    const { title, description, type, grade_level } = req.body;
    const file = req.file; // From multer uploadMiddleware

    if (!file) {
      return res.status(400).json({
        success: false,
        message: 'File aset/materi wajib diunggah',
        data: null,
      });
    }

    // Upload to R2 (Dummy mode currently)
    const asset_url = await uploadToR2(file);

    // Save to Database
    const newMaterial = await Material.create({
      title,
      description,
      type,
      grade_level: parseInt(grade_level),
      asset_url,
    });

    res.status(201).json({
      success: true,
      message: 'Material berhasil ditambahkan',
      data: newMaterial,
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  getMaterials,
  createMaterial,
};
