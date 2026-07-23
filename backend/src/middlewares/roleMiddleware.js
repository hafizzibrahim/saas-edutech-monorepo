const requireSuperadmin = (req, res, next) => {
  if (req.user && req.user.role === 'superadmin') {
    next();
  } else {
    res.status(403).json({
      success: false,
      message: 'Akses ditolak. Fitur ini khusus superadmin.',
      data: null,
    });
  }
};

const requireLifetimeAccess = (req, res, next) => {
  // Superadmin bypasses this check
  if (req.user && req.user.role === 'superadmin') {
    return next();
  }

  // Check if teacher has lifetime access
  if (req.user && req.user.has_lifetime_access === true) {
    next();
  } else {
    res.status(403).json({
      success: false,
      message: 'Akses ditolak. Anda belum memiliki lisensi One-Time Purchase.',
      data: null,
    });
  }
};

module.exports = {
  requireSuperadmin,
  requireLifetimeAccess,
};
