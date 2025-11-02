@echo off
setlocal

REM Create bin directory if it doesn't exist
if not exist "bin" mkdir bin

REM Compile all Java files
echo Compiling Java files...
"C:\Program Files\Java\jdk-17\bin\javac" -d bin -cp ".;./lib/*" ^
    src/database/DatabaseConfig.java ^
    src/utils/PasswordUtils.java ^
    src/dao/UserDAO.java ^
    Register.java ^
    Login.java ^
    VerifyEmail.java

if %ERRORLEVEL% NEQ 0 (
    echo Compilation failed with error code %ERRORLEVEL%
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo Starting application...
echo.

REM Run the application
"C:\Program Files\Java\jdk-17\bin\java" -cp ".;./bin;./lib/*" Login

pause
