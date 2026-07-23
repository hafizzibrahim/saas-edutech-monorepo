const bcrypt = require('bcryptjs');
const { User } = require('../models');
const { generateToken } = require('../utils/jwt');

// 1. Web Login (Email & Password)
const login = async (req, res, next) => {
  try {
    const { email, password } = req.body;

    const user = await User.findOne({ where: { email } });
    if (!user) {
      return res.status(401).json({ success: false, message: 'Email atau password salah', data: null });
    }

    const isMatch = await bcrypt.compare(password, user.password_hash);
    if (!isMatch) {
      return res.status(401).json({ success: false, message: 'Email atau password salah', data: null });
    }

    // Return JWT token for web session
    const token = generateToken({ id: user.id, role: user.role });

    res.json({
      success: true,
      message: 'Login berhasil',
      data: {
        token,
        user: {
          id: user.id,
          name: user.name,
          email: user.email,
          role: user.role,
          has_lifetime_access: user.has_lifetime_access,
        },
      },
    });
  } catch (error) {
    next(error);
  }
};

// 2. Generate 6-Digit PIN (Web Dashboard)
const generatePin = async (req, res, next) => {
  try {
    const user = req.user;

    // Generate random 6 digit string
    const pin = Math.floor(100000 + Math.random() * 900000).toString();
    
    // Set expiry to 24 hours from now
    const pin_expires_at = new Date(Date.now() + 24 * 60 * 60 * 1000);

    // Save to user record
    user.pin = pin;
    user.pin_expires_at = pin_expires_at;
    await user.save();

    res.json({
      success: true,
      message: 'PIN berhasil di-generate',
      data: {
        pin,
        expires_at: pin_expires_at,
      },
    });
  } catch (error) {
    next(error);
  }
};

// 3. IFP Kiosk Login (6-Digit PIN)
const pinLogin = async (req, res, next) => {
  try {
    const { pin } = req.body;

    // Find user by pin
    const user = await User.findOne({ where: { pin } });

    if (!user) {
      return res.status(401).json({ success: false, message: 'PIN tidak valid', data: null });
    }

    // Check expiry
    if (new Date() > user.pin_expires_at) {
      return res.status(401).json({ success: false, message: 'PIN sudah kedaluwarsa', data: null });
    }

    // Clear PIN from database after successful login
    user.pin = null;
    user.pin_expires_at = null;
    await user.save();

    // Return specific Kiosk JWT session
    // We can add a custom claim to signify this is a kiosk session if needed
    const token = generateToken({ id: user.id, role: user.role, session: 'kiosk' });

    res.json({
      success: true,
      message: 'Login IFP berhasil',
      data: {
        token,
        user: {
          id: user.id,
          name: user.name,
          role: user.role,
        },
      },
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  login,
  generatePin,
  pinLogin,
};
