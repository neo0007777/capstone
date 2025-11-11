#!/bin/bash

echo "🔧 Setting up MySQL database for authentication app..."
echo ""

# Wait for MySQL to be ready
echo "⏳ Waiting for MySQL to start..."
sleep 5

# Check if MySQL is running
if ! lsof -i :3306 | grep -q LISTEN; then
    echo "❌ MySQL is not running on port 3306"
    echo "Please start MySQL: brew services start mysql"
    exit 1
fi

echo "✅ MySQL is running"
echo ""

# Try to connect and create database/user
echo "📝 Creating database and user..."

# Option 1: Try without password (if MySQL was installed without root password)
mysql -u root <<EOF 2>/dev/null || mysql -u root -p <<EOF
CREATE DATABASE IF NOT EXISTS authapp;
CREATE USER IF NOT EXISTS 'authuser'@'localhost' IDENTIFIED BY 'authpass';
GRANT ALL PRIVILEGES ON authapp.* TO 'authuser'@'localhost';
FLUSH PRIVILEGES;
SELECT 'Database and user created successfully!' AS Status;
EOF

if [ $? -eq 0 ]; then
    echo "✅ Database and user created successfully!"
else
    echo ""
    echo "⚠️  Could not create database automatically."
    echo "Please run these commands manually:"
    echo ""
    echo "mysql -u root -p"
    echo ""
    echo "Then run:"
    echo "CREATE DATABASE IF NOT EXISTS authapp;"
    echo "CREATE USER IF NOT EXISTS 'authuser'@'localhost' IDENTIFIED BY 'authpass';"
    echo "GRANT ALL PRIVILEGES ON authapp.* TO 'authuser'@'localhost';"
    echo "FLUSH PRIVILEGES;"
    echo "EXIT;"
    exit 1
fi

echo ""
echo "📦 Pushing Prisma schema..."
npx prisma db push

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Setup complete! Your database is ready."
    echo ""
    echo "You can now start the backend:"
    echo "  npm run dev"
else
    echo ""
    echo "❌ Failed to push Prisma schema"
    exit 1
fi

