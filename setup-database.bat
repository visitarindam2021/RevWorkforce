@echo off
echo ========================================
echo RevWorkForce HRM - Database Setup
echo ========================================

REM Check if ojdbc11.jar exists
if not exist "lib\ojdbc11.jar" (
    echo ERROR: ojdbc11.jar not found in lib directory!
    echo Please place your ojdbc11.jar file in the lib\ directory
    pause
    exit /b 1
)

echo Compiling DatabaseSetup...
javac -cp "lib\ojdbc11.jar" -d . src\main\java\com\revworkforce\config\*.java src\main\java\com\revworkforce\util\*.java

if %ERRORLEVEL% neq 0 (
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)

echo Running database setup...
java -cp "lib\ojdbc11.jar;." com.revworkforce.config.DatabaseSetup

echo.
echo Database setup completed.
pause