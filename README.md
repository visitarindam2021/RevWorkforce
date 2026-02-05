# RevWorkForce - Human Resource Management System

A console-based HRM application built with Java and Oracle Database.

## Features
- Employee Management
- Leave Management
- Performance Management
- Role-based Access (Employee, Manager, Admin)

## Prerequisites
- Java 8 or higher
- Oracle Database
- ojdbc11.jar driver

## Setup Instructions

1. **Database Setup**
   - Ensure Oracle Database is running
   - Update database credentials in `src/main/resources/config.properties`

2. **JDBC Driver**
   - Place your `ojdbc11.jar` file in the `lib/` directory

3. **Compile and Run**
   ```bash
   # Compile
   javac -cp "lib/ojdbc11.jar" src/main/java/com/revworkforce/Main.java

   # Run
   java -cp "lib/ojdbc11.jar:src/main/java" com.revworkforce.Main
   ```

## Default Login Credentials
- **Admin**: Employee ID: `ADMIN001`, Password: `admin123`

## Project Structure
```
RevWorkForce/
├── README.md
├── pom.xml
├── .gitignore
├── lib/
│   └── ojdbc11.jar (place your driver here)
├── src/
│   ├── main/
│   │   ├── java/com/revworkforce/
│   │   └── resources/
│   └── test/
└── sql/
    └── schema.sql
```