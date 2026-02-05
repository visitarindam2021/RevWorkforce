-- RevWorkForce HRM Database Schema
-- Oracle SQL Script

-- Drop tables if they exist (ignore errors for non-existent tables)
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE notifications CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE goal_progress CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE goals CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE performance_reviews CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE leave_applications CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE leave_balances CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE leave_types CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE company_holidays CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE employees CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE departments CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE designations CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE users CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

-- Create Users table
CREATE TABLE users (
    user_id NUMBER PRIMARY KEY,
    employee_id VARCHAR2(20) UNIQUE NOT NULL,
    email VARCHAR2(100) UNIQUE NOT NULL,
    password_hash VARCHAR2(255) NOT NULL,
    role VARCHAR2(20) NOT NULL,
    is_active NUMBER(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_user_role CHECK (role IN ('EMPLOYEE', 'MANAGER', 'ADMIN'))
);

-- Create Departments table
CREATE TABLE departments (
    dept_id NUMBER PRIMARY KEY,
    dept_name VARCHAR2(100) NOT NULL,
    dept_code VARCHAR2(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Designations table
CREATE TABLE designations (
    designation_id NUMBER PRIMARY KEY,
    designation_name VARCHAR2(100) NOT NULL,
    designation_code VARCHAR2(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Employees table
CREATE TABLE employees (
    emp_id NUMBER PRIMARY KEY,
    user_id NUMBER REFERENCES users(user_id),
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    phone VARCHAR2(15),
    address VARCHAR2(500),
    date_of_birth DATE,
    joining_date DATE NOT NULL,
    dept_id NUMBER REFERENCES departments(dept_id),
    designation_id NUMBER REFERENCES designations(designation_id),
    manager_id NUMBER REFERENCES employees(emp_id),
    salary NUMBER(10,2),
    emergency_contact VARCHAR2(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Company Holidays table
CREATE TABLE company_holidays (
    holiday_id NUMBER PRIMARY KEY,
    holiday_name VARCHAR2(100) NOT NULL,
    holiday_date DATE NOT NULL,
    is_optional NUMBER(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Leave Types table
CREATE TABLE leave_types (
    leave_type_id NUMBER PRIMARY KEY,
    leave_type_name VARCHAR2(50) NOT NULL,
    leave_type_code VARCHAR2(10) UNIQUE NOT NULL,
    max_days_per_year NUMBER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Leave Balances table
CREATE TABLE leave_balances (
    balance_id NUMBER PRIMARY KEY,
    emp_id NUMBER REFERENCES employees(emp_id),
    leave_type_id NUMBER REFERENCES leave_types(leave_type_id),
    allocated_days NUMBER DEFAULT 0,
    used_days NUMBER DEFAULT 0,
    remaining_days NUMBER DEFAULT 0,
    year NUMBER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Leave Applications table
CREATE TABLE leave_applications (
    application_id NUMBER PRIMARY KEY,
    emp_id NUMBER REFERENCES employees(emp_id),
    leave_type_id NUMBER REFERENCES leave_types(leave_type_id),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_days NUMBER NOT NULL,
    reason VARCHAR2(500),
    status VARCHAR2(20) DEFAULT 'PENDING',
    manager_comments VARCHAR2(500),
    applied_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    approved_date TIMESTAMP,
    approved_by NUMBER REFERENCES employees(emp_id),
    CONSTRAINT chk_leave_status CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED', 'CANCELLED'))
);

-- Create Performance Reviews table
CREATE TABLE performance_reviews (
    review_id NUMBER PRIMARY KEY,
    emp_id NUMBER REFERENCES employees(emp_id),
    review_year NUMBER NOT NULL,
    key_deliverables CLOB,
    major_accomplishments CLOB,
    areas_of_improvement CLOB,
    self_assessment_rating NUMBER(2,1),
    manager_feedback CLOB,
    manager_rating NUMBER(2,1),
    status VARCHAR2(20) DEFAULT 'DRAFT',
    submitted_date TIMESTAMP,
    reviewed_date TIMESTAMP,
    reviewed_by NUMBER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_self_rating CHECK (self_assessment_rating BETWEEN 1 AND 5),
    CONSTRAINT chk_manager_rating CHECK (manager_rating BETWEEN 1 AND 5),
    CONSTRAINT chk_review_status CHECK (status IN ('DRAFT', 'SUBMITTED', 'REVIEWED', 'COMPLETED'))
);

-- Create Goals table
CREATE TABLE goals (
    goal_id NUMBER PRIMARY KEY,
    emp_id NUMBER REFERENCES employees(emp_id),
    goal_description CLOB NOT NULL,
    deadline DATE,
    priority VARCHAR2(10) DEFAULT 'MEDIUM',
    success_metrics VARCHAR2(1000),
    status VARCHAR2(20) DEFAULT 'NOT_STARTED',
    completion_percentage NUMBER(3) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_goal_priority CHECK (priority IN ('HIGH', 'MEDIUM', 'LOW')),
    CONSTRAINT chk_goal_status CHECK (status IN ('NOT_STARTED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED'))
);

-- Create Goal Progress table (will be created after goals table)
-- This table will be created later to avoid forward reference issues

-- Create Goal Progress table
CREATE TABLE goal_progress (
    progress_id NUMBER PRIMARY KEY,
    goal_id NUMBER REFERENCES goals(goal_id),
    progress_note CLOB,
    completion_percentage NUMBER(3),
    updated_by NUMBER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Notifications table
CREATE TABLE notifications (
    notification_id NUMBER PRIMARY KEY,
    emp_id NUMBER REFERENCES employees(emp_id),
    title VARCHAR2(200) NOT NULL,
    message CLOB NOT NULL,
    type VARCHAR2(50) NOT NULL,
    is_read NUMBER(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create sequences for auto-increment (optional - using manual IDs for now)
-- CREATE SEQUENCE user_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE dept_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE designation_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE emp_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE holiday_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE leave_type_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE balance_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE application_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE review_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE goal_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE progress_seq START WITH 10 INCREMENT BY 1;
-- CREATE SEQUENCE notification_seq START WITH 10 INCREMENT BY 1;

-- Insert initial data
-- Note: If you get tablespace privilege errors, run these commands as SYSTEM user:
-- ALTER USER arindam_proj QUOTA UNLIMITED ON USERS;
-- Or create tables in a different tablespace

-- Departments
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Information Technology', 'IT');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Human Resources', 'HR');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'Finance', 'FIN');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Marketing', 'MKT');

-- Designations
INSERT INTO designations (designation_id, designation_name, designation_code) VALUES (1, 'Software Engineer', 'SE');
INSERT INTO designations (designation_id, designation_name, designation_code) VALUES (2, 'Senior Software Engineer', 'SSE');
INSERT INTO designations (designation_id, designation_name, designation_code) VALUES (3, 'Team Lead', 'TL');
INSERT INTO designations (designation_id, designation_name, designation_code) VALUES (4, 'Manager', 'MGR');
INSERT INTO designations (designation_id, designation_name, designation_code) VALUES (5, 'HR Executive', 'HRE');
INSERT INTO designations (designation_id, designation_name, designation_code) VALUES (6, 'Admin', 'ADM');
INSERT INTO designations (designation_id, designation_name, designation_code) VALUES (7, 'Finance Manager', 'FMGR');
INSERT INTO designations (designation_id, designation_name, designation_code) VALUES (8, 'Marketing Manager', 'MMGR');

-- Leave Types (Only Casual, Sick, and Paid Leave)
INSERT INTO leave_types (leave_type_id, leave_type_name, leave_type_code, max_days_per_year) VALUES (1, 'Casual Leave', 'CL', 12);
INSERT INTO leave_types (leave_type_id, leave_type_name, leave_type_code, max_days_per_year) VALUES (2, 'Sick Leave', 'SL', 10);
INSERT INTO leave_types (leave_type_id, leave_type_name, leave_type_code, max_days_per_year) VALUES (3, 'Paid Leave', 'PL', 21);

-- Cleanup commands for existing database (remove Emergency Leave and Privilege Leave if they exist)
-- Run these if you already have data in your database:
-- DELETE FROM leave_balances WHERE leave_type_id IN (4, 5);
-- DELETE FROM leave_applications WHERE leave_type_id IN (4, 5);  
-- DELETE FROM leave_types WHERE leave_type_id IN (4, 5);
-- COMMIT;

-- Default Admin User
INSERT INTO users (user_id, employee_id, email, password_hash, role) VALUES (1, 'ADMIN001', 'admin@revworkforce.com', 'admin123', 'ADMIN');

-- Default Admin Employee
INSERT INTO employees (emp_id, user_id, first_name, last_name, phone, joining_date, dept_id, designation_id, salary) 
VALUES (1, 1, 'System', 'Administrator', '9999999999', SYSDATE, 2, 6, 100000);

-- Sample Company Holidays
INSERT INTO company_holidays (holiday_id, holiday_name, holiday_date) VALUES (1, 'New Year', DATE '2024-01-01');
INSERT INTO company_holidays (holiday_id, holiday_name, holiday_date) VALUES (2, 'Independence Day', DATE '2024-08-15');
INSERT INTO company_holidays (holiday_id, holiday_name, holiday_date) VALUES (3, 'Gandhi Jayanti', DATE '2024-10-02');
INSERT INTO company_holidays (holiday_id, holiday_name, holiday_date) VALUES (4, 'Christmas', DATE '2024-12-25');

-- Create some sample employees for testing (in correct order to avoid foreign key issues)
INSERT INTO users (user_id, employee_id, email, password_hash, role) VALUES (2, 'EMP001', 'john.doe@revworkforce.com', 'password123', 'EMPLOYEE');
INSERT INTO users (user_id, employee_id, email, password_hash, role) VALUES (3, 'MGR001', 'jane.smith@revworkforce.com', 'password123', 'MANAGER');
INSERT INTO users (user_id, employee_id, email, password_hash, role) VALUES (4, 'EMP002', 'test.user@revworkforce.com', 'password123', 'EMPLOYEE');

-- Add more managers for better manager assignment options
INSERT INTO users (user_id, employee_id, email, password_hash, role) VALUES (5, 'MGR002', 'robert.johnson@revworkforce.com', 'password123', 'MANAGER');
INSERT INTO users (user_id, employee_id, email, password_hash, role) VALUES (6, 'MGR003', 'sarah.wilson@revworkforce.com', 'password123', 'MANAGER');
INSERT INTO users (user_id, employee_id, email, password_hash, role) VALUES (7, 'MGR004', 'michael.brown@revworkforce.com', 'password123', 'MANAGER');

-- First create managers (without manager_id)
INSERT INTO employees (emp_id, user_id, first_name, last_name, phone, joining_date, dept_id, designation_id, salary) 
VALUES (3, 3, 'Jane', 'Smith', '9876543211', DATE '2022-06-01', 1, 4, 80000);

INSERT INTO employees (emp_id, user_id, first_name, last_name, phone, joining_date, dept_id, designation_id, salary) 
VALUES (5, 5, 'Robert', 'Johnson', '9876543212', DATE '2021-03-15', 2, 4, 85000);

INSERT INTO employees (emp_id, user_id, first_name, last_name, phone, joining_date, dept_id, designation_id, salary) 
VALUES (6, 6, 'Sarah', 'Wilson', '9876543213', DATE '2020-09-10', 3, 7, 90000);

INSERT INTO employees (emp_id, user_id, first_name, last_name, phone, joining_date, dept_id, designation_id, salary) 
VALUES (7, 7, 'Michael', 'Brown', '9876543214', DATE '2019-11-20', 4, 8, 88000);

-- Then create employees with manager references
INSERT INTO employees (emp_id, user_id, first_name, last_name, phone, joining_date, dept_id, designation_id, salary, manager_id) 
VALUES (2, 2, 'John', 'Doe', '9876543210', DATE '2023-01-15', 1, 1, 50000, 3);

INSERT INTO employees (emp_id, user_id, first_name, last_name, phone, joining_date, dept_id, designation_id, salary, manager_id) 
VALUES (4, 4, 'Test', 'User', '1234567890', DATE '2023-05-10', 2, 5, 50000, 5);

-- Create leave balances for sample employees (now emp_id=2 exists)
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (1, 2, 1, 12, 4, 8, 2024);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (2, 2, 2, 10, 0, 10, 2024);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (3, 2, 3, 21, 6, 15, 2024);

-- Add Emergency Leave to leave types
INSERT INTO leave_types (leave_type_id, leave_type_name, leave_type_code, max_days_per_year) VALUES (5, 'Emergency Leave', 'EL', 5);

-- Add leave balances for Employee 4 (Test User) - Complete set for 2026
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (4, 4, 1, 12, 2, 10, 2024);

-- Add complete leave balances for 2026 for all employees
-- Employee 2 (John Doe) - 2026 balances
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (10, 2, 1, 12, 0, 12, 2026);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (11, 2, 2, 10, 0, 10, 2026);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (12, 2, 3, 21, 0, 21, 2026);

-- Employee 4 (Test User) - 2026 balances
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (13, 4, 1, 12, 0, 12, 2026);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (14, 4, 2, 10, 0, 10, 2026);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (15, 4, 3, 21, 0, 21, 2026);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (5, 4, 2, 10, 1, 9, 2024);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (6, 4, 3, 21, 3, 18, 2024);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (7, 4, 4, 5, 0, 5, 2024);

-- Add leave balances for Employee 5 (Robert Johnson)
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (8, 5, 1, 12, 0, 12, 2024);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (9, 5, 2, 10, 0, 10, 2024);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (10, 5, 3, 21, 0, 21, 2024);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (11, 5, 4, 5, 0, 5, 2024);

-- Add Emergency Leave balances for all employees
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (12, 2, 5, 5, 0, 5, 2024);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (13, 4, 5, 5, 0, 5, 2024);
INSERT INTO leave_balances (balance_id, emp_id, leave_type_id, allocated_days, used_days, remaining_days, year) 
VALUES (14, 5, 5, 5, 0, 5, 2024);

-- Add some sample leave applications for testing
-- Application 1: John Doe - Approved Casual Leave
INSERT INTO leave_applications (application_id, emp_id, leave_type_id, start_date, end_date, total_days, reason, status, applied_date, approved_date, approved_by, manager_comments) 
VALUES (1, 2, 1, DATE '2024-01-15', DATE '2024-01-17', 3, 'Family function', 'APPROVED', TIMESTAMP '2024-01-10 09:00:00', TIMESTAMP '2024-01-11 14:30:00', 3, 'Approved for family function');

-- Application 2: John Doe - Pending Sick Leave
INSERT INTO leave_applications (application_id, emp_id, leave_type_id, start_date, end_date, total_days, reason, status, applied_date) 
VALUES (2, 2, 2, DATE '2024-02-05', DATE '2024-02-07', 3, 'Medical checkup', 'PENDING', TIMESTAMP '2024-02-01 10:15:00');

-- Application 3: Test User - Approved Paid Leave
INSERT INTO leave_applications (application_id, emp_id, leave_type_id, start_date, end_date, total_days, reason, status, applied_date, approved_date, approved_by, manager_comments) 
VALUES (3, 4, 3, DATE '2024-01-20', DATE '2024-01-22', 3, 'Personal work', 'APPROVED', TIMESTAMP '2024-01-15 11:00:00', TIMESTAMP '2024-01-16 16:45:00', 5, 'Approved for personal work');

-- Application 4: Test User - Pending Casual Leave
INSERT INTO leave_applications (application_id, emp_id, leave_type_id, start_date, end_date, total_days, reason, status, applied_date) 
VALUES (4, 4, 1, DATE '2024-02-10', DATE '2024-02-12', 3, 'Wedding to attend', 'PENDING', TIMESTAMP '2024-02-05 09:30:00');

-- Application 5: John Doe - Rejected Leave
INSERT INTO leave_applications (application_id, emp_id, leave_type_id, start_date, end_date, total_days, reason, status, applied_date, approved_date, approved_by, manager_comments) 
VALUES (5, 2, 3, DATE '2024-03-01', DATE '2024-03-05', 5, 'Vacation', 'REJECTED', TIMESTAMP '2024-02-20 14:00:00', TIMESTAMP '2024-02-21 10:30:00', 3, 'Project deadline approaching, cannot approve leave');

-- Add more sample applications for other employees
-- Application 6: Jane Smith (Manager) - Approved Emergency Leave
INSERT INTO leave_applications (application_id, emp_id, leave_type_id, start_date, end_date, total_days, reason, status, applied_date, approved_date, approved_by, manager_comments) 
VALUES (6, 3, 5, DATE '2024-01-25', DATE '2024-01-26', 2, 'Family emergency', 'APPROVED', TIMESTAMP '2024-01-24 08:00:00', TIMESTAMP '2024-01-24 10:00:00', 1, 'Emergency approved');

-- Application 7: Robert Johnson (HR Manager) - Pending Sick Leave
INSERT INTO leave_applications (application_id, emp_id, leave_type_id, start_date, end_date, total_days, reason, status, applied_date) 
VALUES (7, 5, 2, DATE '2024-02-15', DATE '2024-02-16', 2, 'Medical appointment', 'PENDING', TIMESTAMP '2024-02-10 09:30:00');

-- Application 8: Sarah Wilson (Finance Manager) - Approved Casual Leave
INSERT INTO leave_applications (application_id, emp_id, leave_type_id, start_date, end_date, total_days, reason, status, applied_date, approved_date, approved_by, manager_comments) 
VALUES (8, 6, 1, DATE '2024-01-30', DATE '2024-02-01', 3, 'Personal work', 'APPROVED', TIMESTAMP '2024-01-25 11:00:00', TIMESTAMP '2024-01-26 14:00:00', 1, 'Approved for personal work');

-- Application 9: Michael Brown (Marketing Manager) - Rejected Paid Leave
INSERT INTO leave_applications (application_id, emp_id, leave_type_id, start_date, end_date, total_days, reason, status, applied_date, approved_date, approved_by, manager_comments) 
VALUES (9, 7, 3, DATE '2024-02-20', DATE '2024-02-25', 6, 'Vacation trip', 'REJECTED', TIMESTAMP '2024-02-15 16:00:00', TIMESTAMP '2024-02-16 09:00:00', 1, 'Budget planning period, cannot approve extended leave');

COMMIT;

-- Display success message
SELECT 'RevWorkForce Database Schema Created Successfully!' AS STATUS FROM DUAL;