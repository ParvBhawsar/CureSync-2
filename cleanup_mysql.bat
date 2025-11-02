@echo off
setlocal enabledelayedexpansion

echo Removing MySQL related files and updating to SQLite...
echo.

REM Remove MySQL connector JAR
if exist "lib\mysql-connector-j-9.4.0.jar" (
    echo Removing MySQL connector JAR...
    del "lib\mysql-connector-j-9.4.0.jar"
)

REM Remove MySQL source files
if exist "src\generated\java\com\mysql" (
    echo Removing MySQL generated source files...
    rmdir /s /q "src\generated\java\com\mysql"
)

if exist "src\main\core-api\java\com\mysql" (
    rmdir /s /q "src\main\core-api\java\com\mysql"
)

if exist "src\main\core-impl\java\com\mysql" (
    rmdir /s /q "src\main\core-impl\java\com\mysql"
)

if exist "src\main\protocol-impl\java\com\mysql" (
    rmdir /s /q "src\main\protocol-impl\java\com\mysql"
)

if exist "src\main\user-impl\java\com\mysql" (
    rmdir /s /q "src\main\user-impl\java\com\mysql"
)

REM Remove MySQL documentation
if exist "src\main\doc\mysqlx-overview.html" (
    del "src\main\doc\mysqlx-overview.html"
)

REM Remove MySQL batch files
if exist "database_setup.sql" (
    echo Removing MySQL setup script...
    del "database_setup.sql"
)

if exist "run.bat" (
    echo Removing MySQL run script...
    del "run.bat"
)

echo.
echo Cleanup complete! The project is now configured for SQLite.
echo You can now use run_sqlite.bat to start the application.
echo.
pause
