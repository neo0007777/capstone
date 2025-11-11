-- Create database
CREATE DATABASE IF NOT EXISTS authapp;

-- Create user and grant privileges
CREATE USER IF NOT EXISTS 'authuser'@'localhost' IDENTIFIED BY 'authpass';
GRANT ALL PRIVILEGES ON authapp.* TO 'authuser'@'localhost';
FLUSH PRIVILEGES;

-- Verify
SELECT 'Database and user created successfully!' AS Status;
SHOW DATABASES LIKE 'authapp';
SELECT User, Host FROM mysql.user WHERE User='authuser';

