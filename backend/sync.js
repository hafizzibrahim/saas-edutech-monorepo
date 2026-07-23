const { sequelize } = require('./src/models');
const seedSuperadmin = require('./src/seeders/superadmin');

async function syncAndSeed() {
  try {
    // Authenticate and sync all models
    await sequelize.authenticate();
    console.log('✅ Connection to database has been established successfully.');
    
    // Sync all defined models to the DB
    // { alter: true } checks what is the current state of the table in the database
    // and then performs the necessary changes in the table to make it match the model.
    await sequelize.sync({ alter: true });
    console.log('✅ All models were synchronized successfully.');

    // Run the seeder
    await seedSuperadmin();

    console.log('🎉 Database setup completed!');
    process.exit(0);
  } catch (error) {
    console.error('❌ Unable to setup the database:', error);
    process.exit(1);
  }
}

syncAndSeed();
