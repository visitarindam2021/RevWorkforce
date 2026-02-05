@echo off
echo ========================================
echo RevWorkForce Project Verification
echo ========================================

echo.
echo [1/6] Checking Project Structure...
if not exist "src\main\java\com\revworkforce\Main.java" (
    echo ❌ Main.java not found
    goto :error
)
if not exist "lib\ojdbc11.jar" (
    echo ❌ ojdbc11.jar not found in lib directory
    goto :error
)
echo ✅ Project structure OK

echo.
echo [2/6] Checking Model Classes...
for %%f in (User.java UserRole.java Employee.java Department.java Designation.java LeaveApplication.java LeaveBalance.java Notification.java) do (
    if not exist "src\main\java\com\revworkforce\model\%%f" (
        echo ❌ Missing model: %%f
        goto :error
    )
)
echo ✅ All model classes present

echo.
echo [3/6] Checking DAO Classes...
for %%f in (UserDAO.java EmployeeDAO.java LeaveDAO.java) do (
    if not exist "src\main\java\com\revworkforce\dao\%%f" (
        echo ❌ Missing DAO: %%f
        goto :error
    )
)
echo ✅ All DAO classes present

echo.
echo [4/6] Checking Service Classes...
for %%f in (AuthService.java EmployeeService.java LeaveService.java) do (
    if not exist "src\main\java\com\revworkforce\service\%%f" (
        echo ❌ Missing service: %%f
        goto :error
    )
)
echo ✅ All service classes present

echo.
echo [5/6] Compiling Project...
if not exist "target\classes" mkdir target\classes
javac -cp "lib\ojdbc11.jar" -d target\classes src\main\java\com\revworkforce\*.java src\main\java\com\revworkforce\*\*.java 2>compile_errors.txt

if %ERRORLEVEL% neq 0 (
    echo ❌ Compilation failed! Check compile_errors.txt
    type compile_errors.txt
    goto :error
)
echo ✅ Compilation successful

echo.
echo [6/6] Testing Database Connection...
java -cp "lib\ojdbc11.jar;target\classes" com.revworkforce.config.DatabaseConfig >db_test.txt 2>&1

if %ERRORLEVEL% neq 0 (
    echo ⚠️  Database connection test failed - check db_test.txt
    echo This might be OK if database is not running
) else (
    echo ✅ Database connection test passed
)

echo.
echo ========================================
echo ✅ PROJECT VERIFICATION COMPLETED
echo ========================================
echo.
echo Your project is ready! You can now run:
echo   run.bat
echo.
echo Login credentials:
echo   Admin: ADMIN001 / admin123
echo   Manager: MGR001 / password123
echo   Employee: EMP001 / password123
echo.
goto :end

:error
echo.
echo ========================================
echo ❌ VERIFICATION FAILED
echo ========================================
echo Please fix the issues above and try again.
pause
exit /b 1

:end
if exist compile_errors.txt del compile_errors.txt
if exist db_test.txt del db_test.txt
pause