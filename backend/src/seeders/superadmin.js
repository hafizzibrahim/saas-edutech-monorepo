const bcrypt = require('bcryptjs');
const { User } = require('../models');

async function seedSuperadmin() {
  try {
    const adminEmail = 'admin@saasedtech.com';
    const existingAdmin = await User.findOne({ where: { email: adminEmail } });

    if (!existingAdmin) {
      const passwordHash = await bcrypt.hash('superadmin123', 10);
      
      await User.create({
        name: 'Super Administrator',
        email: adminEmail,
        password_hash: passwordHash,
        role: 'superadmin',
        has_lifetime_access: true,
      });

      console.log('✅ Superadmin seeded successfully.');
    } else {
      console.log('ℹ️ Superadmin already exists.');
    }
  } catch (error) {
    console.error('❌ Error seeding superadmin:', error);
  }
}

module.exports = seedSuperadmin;
