@echo off
setlocal enabledelayedexpansion

REM ============================================
REM CURE SYNC - SQLite Version
REM ============================================

echo Setting up CURE SYNC with SQLite...
echo.

REM Set Java Home - Update this path if your JDK is in a different location
set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_291
set PATH=%JAVA_HOME%\bin;%PATH%

REM Set SQLite JDBC driver path
set SQLITE_DRIVER=lib\sqlite-jdbc-3.42.0.0.jar

REM Create required directories
if not exist "lib" mkdir lib
if not exist "bin" mkdir bin
if not exist "bin\src\database" mkdir "bin\src\database"
if not exist "bin\src\utils" mkdir "bin\src\utils"
if not exist "bin\src\dao" mkdir "bin\src\dao"

REM Download SQLite JDBC driver if it doesn't exist
if not exist "%SQLITE_DRIVER%" (
    echo Downloading SQLite JDBC driver...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/xerial/sqlite-jdbc/releases/download/3.42.0.0/sqlite-jdbc-3.42.0.0.jar' -OutFile '%SQLITE_DRIVER%'"
    if errorlevel 1 (
        echo Failed to download SQLite JDBC driver. Please download it manually from:
        echo https://github.com/xerial/sqlite-jdbc/releases/download/3.42.0.0/sqlite-jdbc-3.42.0.0.jar
        echo and place it in the lib folder.
        pause
        exit /b 1
    )
)

echo Compiling Java files...
"%JAVA_HOME%\bin\javac" -d bin -cp ".;%SQLITE_DRIVER%" ^
    src/database/SQLiteDatabaseConfig.java ^
    src/utils/PasswordUtils.java ^
    src/dao/UserDAO.java ^
    src/dao/SkinConditionDAO.java ^
    Login.java ^
    Register.java ^
    VerifyEmail.java ^
    MainApplication.java

if errorlevel 1 (
    echo.
    echo Compilation failed. Please check the error messages above.
    pause
    exit /b 1
)

echo.
echo Starting CURE SYNC...
echo.

REM Run the application
"%JAVA_HOME%\bin\java" -cp "./bin;%SQLITE_DRIVER%" Login

if errorlevel 1 (
    echo.
    echo Application failed to start. Please check the error messages above.
    echo.
    echo Common issues:
    echo 1. Make sure you have Java 8 or later installed
    echo 2. Check if the SQLite JDBC driver was downloaded correctly
    echo 3. Verify all source files are in the correct locations
    echo 4. Make sure no other application is using the database file
    echo.
    pause
    exit /b 1
)

pause
