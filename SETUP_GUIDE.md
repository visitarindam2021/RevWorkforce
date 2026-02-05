# RevWorkForce HRM System - Complete Setup Guide

## Prerequisites

1. **Java Development Kit (JDK) 8 or higher**
   - Download from Oracle or use OpenJDK
   - Ensure `java` and `javac` commands are available in PATH

2. **Oracle Database**
   - Oracle Database 11g or higher
   - Oracle Database XE (Express Edition) is sufficient for development

3. **Oracle JDBC Driver**
   - Download `ojdbc11.jar` from Oracle website
   - Compatible with Oracle Database 11g and higher

## Step-by-Step Setup

### 1. Download and Setup Oracle Database

1. Download Oracle Database XE from Oracle website
2. Install Oracle Database XE
3. Note down the connection details:
   - Host: localhost
   - Port: 1521
   - SID: xe
   - Username: your_username
   - Password: your_password

### 2. Setup Project

1. Clone or download the RevWorkForce project
2. Place your `ojdbc11.jar` file in the `lib/` directory
3. Update database configuration in `src/main/resources/config.properties`:

```properties
db.url=jdbc:oracle:thin:@localhost:1521:xe
db.username=your_username
db.password=your_password
```

### 3. Create Database Schema

#### Option 1: Using SQL Script (Recommended)
1. Connect to your Oracle database using SQL*Plus or Oracle SQL Developer
2. Run the SQL script located at `sql/schema.sql`
3. This will create all necessary tables, sequences, and initial data

#### Option 2: Using Java Setup (Alternative)
1. Run the database setup batch file:
   ```cmd
   setup-database.bat
   ```

### 4. Compile and Run Application

#### Using Batch File (Windows - Recommended)
```cmd
run.bat
```

#### Manual Compilation (All Platforms)
```bash
# Compile
javac -cp "lib/ojdbc11.jar" -d . src/main/java/com/revworkforce/*.java src/main/java/com/revworkforce/*/*.java

# Run
java -cp "lib/ojdbc11.jar:." com.revworkforce.Main
```

**Note for Windows:** Use semicolon (;) instead of colon (:) in classpath:
```cmd
java -cp "lib/ojdbc11.jar;." com.revworkforce.Main
```

## Default Login Credentials

- **Employee ID:** ADMIN001
- **Password:** admin123

## Project Structure

```
RevWorkForce/
├── README.md
├── SETUP_GUIDE.md
├── pom.xml
├── .gitignore
├── run.bat                     # Windows run script
├── setup-database.bat          # Windows database setup script
├── lib/
│   └── ojdbc11.jar            # Place your Oracle JDBC driver here
├── logs/                      # Application logs (created automatically)
├── sql/
│   └── schema.sql             # Database schema script
├── src/
│   ├── main/
│   │   ├── java/com/revworkforce/
│   │   │   ├── Main.java                    # Application entry point
│   │   │   ├── config/
│   │   │   │   ├── DatabaseConfig.java     # Database configuration
│   │   │   │   └── DatabaseSetup.java      # Database setup utility
│   │   │   ├── model/
│   │   │   │   ├── User.java               # User model
│   │   │   │   ├── UserRole.java           # User role enum
│   │   │   │   ├── Employee.java           # Employee model
│   │   │   │   ├── LeaveApplication.java   # Leave application model
│   │   │   │   └── LeaveBalance.java       # Leave balance model
│   │   │   ├── dao/
│   │   │   │   └── UserDAO.java            # User data access object
│   │   │   ├── service/
│   │   │   │   └── AuthService.java        # Authentication service
│   │   │   ├── util/
│   │   │   │   ├── PasswordUtil.java       # Password utilities
│   │   │   │   └── InputValidator.java     # Input validation utilities
│   │   │   └── view/
│   │   │       ├── LoginView.java          # Login interface
│   │   │       ├── EmployeeDashboard.java  # Employee dashboard
│   │   │       ├── ManagerDashboard.java   # Manager dashboard
│   │   │       └── AdminDashboard.java     # Admin dashboard
│   │   └── resources/
│   │       ├── config.properties           # Application configuration
│   │       └── log4j2.xml                 # Logging configuration
│   └── test/java/com/revworkforce/util/
│       └── PasswordUtilTest.java          # Unit tests
```

## Features Implemented

### Core Features
- ✅ User Authentication (Login/Logout)
- ✅ Role-based Access Control (Employee, Manager, Admin)
- ✅ Password Management
- ✅ Database Configuration
- ✅ Logging System
- ✅ Input Validation

### User Interfaces
- ✅ Login Screen
- ✅ Employee Dashboard
- ✅ Manager Dashboard  
- ✅ Admin Dashboard

### Database Schema
- ✅ Complete database schema with all required tables
- ✅ Sample data insertion
- ✅ Proper relationships and constraints

## Features to be Implemented

The current version provides the complete project structure and basic functionality. The following features are designed and ready for implementation:

### Employee Features
- Leave Management (Apply, View, Cancel)
- Performance Reviews
- Goal Setting and Tracking
- Profile Management

### Manager Features
- Team Leave Approval
- Performance Review Management
- Team Reporting
- Goal Tracking

### Admin Features
- Employee Management (CRUD)
- Leave Configuration
- System Reports
- Department/Designation Management

## Troubleshooting

### Common Issues

1. **"ojdbc11.jar not found"**
   - Ensure the JDBC driver is placed in the `lib/` directory
   - Download from Oracle official website

2. **Database connection failed**
   - Check Oracle Database is running
   - Verify connection details in `config.properties`
   - Test connection using SQL*Plus or SQL Developer

3. **Compilation errors**
   - Ensure JDK is properly installed
   - Check JAVA_HOME environment variable
   - Verify all source files are present

4. **"Class not found" errors**
   - Ensure classpath includes the JDBC driver
   - Check compilation was successful

### Getting Help

1. Check the logs in the `logs/` directory for detailed error information
2. Verify database schema is created properly
3. Ensure all dependencies are in place

## Development Notes

- The application uses Log4j2 for logging
- Database connections are managed through DatabaseConfig singleton
- Input validation is handled by InputValidator utility
- Password hashing is implemented (simplified for demo)
- The architecture supports easy extension to web-based application

## Next Steps for Development

1. Implement remaining DAO classes (EmployeeDAO, LeaveDAO, etc.)
2. Complete service layer implementations
3. Add comprehensive error handling
4. Implement remaining UI features
5. Add unit tests for all components
6. Consider migration to Spring Boot for web interface

## License

This project is for educational purposes. Please ensure compliance with Oracle Database licensing terms.