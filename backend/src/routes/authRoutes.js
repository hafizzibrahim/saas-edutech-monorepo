const express = require('express');
const router = express.Router();
const authController = require('../controllers/authController');
const authMiddleware = require('../middlewares/authMiddleware');
const { requireLifetimeAccess } = require('../middlewares/roleMiddleware');
const validateRequest = require('../middlewares/validateRequest');
const { loginSchema, pinLoginSchema } = require('../utils/validators/authValidators');

// POST /api/auth/login
router.post('/login', validateRequest(loginSchema), authController.login);

// POST /api/auth/generate-pin
// Harus login dan harus punya lifetime access (atau superadmin)
router.post('/generate-pin', authMiddleware, requireLifetimeAccess, authController.generatePin);

// POST /api/auth/pin-login
router.post('/pin-login', validateRequest(pinLoginSchema), authController.pinLogin);

module.exports = router;
