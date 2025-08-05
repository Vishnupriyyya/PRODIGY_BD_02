Write-Host "========================================" -ForegroundColor Green
Write-Host "   User Management API Setup" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "Step 1: Checking MySQL installation..." -ForegroundColor Yellow
try {
    $mysqlVersion = mysql --version 2>$null
    if ($mysqlVersion) {
        Write-Host "MySQL is installed!" -ForegroundColor Green
        Write-Host $mysqlVersion -ForegroundColor Cyan
    }
} catch {
    Write-Host "MySQL is not installed." -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install MySQL using one of these options:" -ForegroundColor Yellow
    Write-Host "1. Download MySQL Installer: https://dev.mysql.com/downloads/installer/" -ForegroundColor Cyan
    Write-Host "2. Download XAMPP: https://www.apachefriends.org/download.html" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "After installation, run this script again." -ForegroundColor Yellow
    Read-Host "Press Enter to continue"
    exit
}

Write-Host ""
Write-Host "Step 2: Creating database..." -ForegroundColor Yellow
try {
    mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS user_management_db;"
    Write-Host "Database created successfully!" -ForegroundColor Green
} catch {
    Write-Host "Failed to create database. Please check your MySQL installation." -ForegroundColor Red
    Write-Host "Make sure MySQL is running and you have the correct password." -ForegroundColor Red
    Read-Host "Press Enter to continue"
    exit
}

Write-Host ""
Write-Host "Step 3: Starting the API server..." -ForegroundColor Yellow
Write-Host "The server will start on http://localhost:3000" -ForegroundColor Cyan
Write-Host "API endpoints will be available at http://localhost:3000/api" -ForegroundColor Cyan
Write-Host ""
npm run dev 