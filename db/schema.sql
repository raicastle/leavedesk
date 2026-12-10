-- WARNING: Drops all LeaveDesk tables and their data. Local development only.
-- LeaveDesk database schema
-- Run with: psql leavedesk -f db/schema.sql

-- Start clean so this file can be run again safely.
-- Drop "child" tables first, because they point to the parents.
DROP TABLE IF EXISTS leave_requests;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- 1. Departments
CREATE TABLE departments (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- 2. Employees (each belongs to one department)
CREATE TABLE employees (
    id            SERIAL PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(150) NOT NULL UNIQUE,
    role          VARCHAR(20)  NOT NULL DEFAULT 'EMPLOYEE'
                  CHECK (role IN ('EMPLOYEE', 'MANAGER')),
    department_id INT NOT NULL REFERENCES departments(id)
);

-- 3. Leave requests (each belongs to one employee)
CREATE TABLE leave_requests (
    id          SERIAL PRIMARY KEY,
    employee_id INT  NOT NULL REFERENCES employees(id),
    leave_type  VARCHAR(20) NOT NULL
                CHECK (leave_type IN ('VACATION', 'SICK', 'EMERGENCY')),
    start_date  DATE NOT NULL,
    end_date    DATE NOT NULL,
    reason      TEXT,
    status      VARCHAR(20) NOT NULL DEFAULT 'PENDING'
                CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED')),
    created_at  TIMESTAMP NOT NULL DEFAULT NOW(),
    CHECK (end_date >= start_date)
);

-- PostgreSQL does not index foreign key columns automatically.
-- These indexes speed up JOINs and lookups by department/employee.
CREATE INDEX idx_employees_department_id   ON employees(department_id);
CREATE INDEX idx_leave_requests_employee_id ON leave_requests(employee_id);