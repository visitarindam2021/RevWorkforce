@echo off
echo ========================================
echo RevWorkForce HRM System - Setup Script
echo ========================================

REM Check if ojdbc11.jar exists
if not exist "lib\ojdbc11.jar" (
    echo ERROR: ojdbc11.jar not found in lib directory!
    echo Please place your ojdbc11.jar file in the lib\ directory
    pause
    exit /b 1
)

REM Create logs directory if it doesn't exist
if not exist "logs" mkdir logs

echo Compiling Java files...
javac -cp "lib\ojdbc11.jar" -d . src\main\java\com\revworkforce\*.java src\main\java\com\revworkforce\config\*.java src\main\java\com\revworkforce\model\*.java src\main\java\com\revworkforce\dao\*.java src\main\java\com\revworkforce\service\*.java src\main\java\com\revworkforce\util\*.java src\main\java\com\revworkforce\view\*.java

if %ERRORLEVEL% neq 0 (
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)

echo Compilation successful!
echo.
echo Starting RevWorkForce HRM System...
echo.

REM Run the application
java -cp "lib\ojdbc11.jar;." com.revworkforce.Main

echo.
echo Application terminated.
pause