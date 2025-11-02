@echo off
echo ===========================================
echo CURE SYNC - Database Setup
echo ===========================================

echo.
echo [1/3] Stopping MySQL service if running...
net stop MySQL80 >nul 2>&1

echo [2/3] Starting MySQL service...
net start MySQL80 >nul 2>&1

echo [3/3] Setting up database and tables...
mysql -u root -pdevashya < full_database_setup.sql

echo.
echo ===========================================
echo Database setup complete!
echo ===========================================
echo.
echo You can now run the application using:
echo java -cp ".;lib/*" Login
echo.
pause
