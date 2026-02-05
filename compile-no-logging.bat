@echo off
echo ========================================
echo Compiling RevWorkForce (No Logging)
echo ========================================

echo Creating backup of original files...
if not exist "backup" mkdir backup

echo Temporarily removing Log4j dependencies...

REM Create temporary versions without logging
echo Creating temp Main.java...
(
echo package com.revworkforce;
echo.
echo import com.revworkforce.config.DatabaseConfig;
echo import com.revworkforce.view.LoginView;
echo.
echo public class Main {
echo     public static void main^(String[] args^) {
echo         try {
echo             displayApplicationHeader^(^);
echo             initializeDatabase^(^);
echo             startApplication^(^);
echo         } catch ^(Exception e^) {
echo             System.err.println^("❌ Application failed to start: " + e.getMessage^(^)^);
echo             System.err.println^("Please check your database configuration and try again."^);
echo             System.exit^(1^);
echo         }
echo     }
echo.
echo     private static void displayApplicationHeader^(^) {
echo         System.out.println^("\n" + "=".repeat^(60^)^);
echo         System.out.println^("    REVWORKFORCE - HUMAN RESOURCE MANAGEMENT SYSTEM"^);
echo         System.out.println^("                    Version 1.0.0"^);
echo         System.out.println^("=".repeat^(60^)^);
echo         System.out.println^("Initializing application..."^);
echo     }
echo.
echo     private static void initializeDatabase^(^) {
echo         System.out.println^("Checking database connection..."^);
echo         try {
echo             DatabaseConfig dbConfig = DatabaseConfig.getInstance^(^);
echo             dbConfig.testConnection^(^);
echo             System.out.println^("✅ Database connection successful"^);
echo         } catch ^(Exception e^) {
echo             System.err.println^("❌ Database connection failed!"^);
echo             throw new RuntimeException^("Database initialization failed", e^);
echo         }
echo     }
echo.
echo     private static void startApplication^(^) {
echo         System.out.println^("✅ Application initialized successfully!"^);
echo         try {
echo             LoginView loginView = new LoginView^(^);
echo             if ^(loginView.showLoginScreen^(^)^) {
echo                 loginView.showMainMenu^(^);
echo             } else {
echo                 System.out.println^("Login failed. Exiting application."^);
echo             }
echo         } catch ^(Exception e^) {
echo             System.err.println^("❌ An error occurred: " + e.getMessage^(^)^);
echo         } finally {
echo             System.out.println^("\nThank you for using RevWorkForce HRM System!"^);
echo         }
echo     }
echo }
) > src\main\java\com\revworkforce\Main_temp.java

echo Compiling without logging...
if not exist "target\classes" mkdir target\classes

javac -encoding UTF-8 -cp "lib\ojdbc11.jar" -d target\classes src\main\java\com\revworkforce\model\*.java
javac -encoding UTF-8 -cp "lib\ojdbc11.jar;target\classes" -d target\classes src\main\java\com\revworkforce\util\*.java
javac -encoding UTF-8 -cp "lib\ojdbc11.jar;target\classes" -d target\classes src\main\java\com\revworkforce\config\DatabaseConfig.java
javac -encoding UTF-8 -cp "lib\ojdbc11.jar;target\classes" -d target\classes src\main\java\com\revworkforce\dao\UserDAO.java
javac -encoding UTF-8 -cp "lib\ojdbc11.jar;target\classes" -d target\classes src\main\java\com\revworkforce\service\AuthService.java
javac -encoding UTF-8 -cp "lib\ojdbc11.jar;target\classes" -d target\classes src\main\java\com\revworkforce\view\*.java
javac -encoding UTF-8 -cp "lib\ojdbc11.jar;target\classes" -d target\classes src\main\java\com\revworkforce\Main_temp.java

if %ERRORLEVEL% neq 0 (
    echo ❌ Compilation failed!
    pause
    exit /b 1
)

echo ✅ Compilation successful!
echo.
echo Running application...
java -cp "target\classes;lib\ojdbc11.jar" com.revworkforce.Main_temp

pause