const express = require('express');
const router = express.Router();
const materialController = require('../controllers/materialController');
const authMiddleware = require('../middlewares/authMiddleware');
const { requireSuperadmin, requireLifetimeAccess } = require('../middlewares/roleMiddleware');
const validateRequest = require('../middlewares/validateRequest');
const { queryMaterialSchema, createMaterialSchema } = require('../utils/validators/materialValidators');
const upload = require('../middlewares/uploadMiddleware');

// GET /api/materials (Teachers with lifetime access or superadmin)
router.get(
  '/', 
  authMiddleware, 
  requireLifetimeAccess, 
  validateRequest(queryMaterialSchema, 'query'), 
  materialController.getMaterials
);

// POST /api/materials (Superadmin ONLY)
// Note: validateRequest for body runs AFTER multer processes the form-data
router.post(
  '/', 
  authMiddleware, 
  requireSuperadmin, 
  upload.single('file'), 
  validateRequest(createMaterialSchema), 
  materialController.createMaterial
);

module.exports = router;
