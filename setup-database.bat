@echo off
echo ========================================
echo    User Management API Setup
echo ========================================
echo.

echo Step 1: Installing MySQL...
echo Please download and install MySQL from: https://dev.mysql.com/downloads/installer/
echo Or install XAMPP from: https://www.apachefriends.org/download.html
echo.
echo After installation, run this script again to create the database.
echo.
pause

echo Step 2: Creating database...
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS user_management_db;"
if %errorlevel% equ 0 (
    echo Database created successfully!
    echo.
    echo Step 3: Starting the API server...
    npm run dev
) else (
    echo Failed to create database. Please check your MySQL installation.
    echo Make sure MySQL is running and you have the correct password.
)

pause 