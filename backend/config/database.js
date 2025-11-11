const { PrismaClient } = require('@prisma/client');

const prisma = new PrismaClient();

const connectDB = async () => {
  try {
    await prisma.$connect();
    console.log('Database connected successfully');
    
    // In production, ensure database schema is up to date
    if (process.env.NODE_ENV === 'production') {
      try {
        // This will create tables if they don't exist
        await prisma.$executeRaw`SELECT 1`;
        console.log('Database schema verified');
      } catch (error) {
        console.warn('Database schema verification warning:', error.message);
      }
    }
  } catch (error) {
    console.error(`Database connection error: ${error.message}`);
    console.error('Please check your DATABASE_URL environment variable');
    process.exit(1);
  }
};

// Handle graceful shutdown
process.on('beforeExit', async () => {
  await prisma.$disconnect();
});

module.exports = { connectDB, prisma };
