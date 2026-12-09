-- LeaveDesk sample data for local development
-- Run AFTER schema.sql: psql leavedesk -f db/seed.sql
-- IDs below assume fresh tables (schema.sql resets them).

INSERT INTO departments (name) VALUES
    ('Engineering'),   -- id 1
    ('Human Resources'), -- id 2
    ('Finance');       -- id 3

INSERT INTO employees (full_name, email, role, department_id) VALUES
    ('Ana Santos',   'ana@leavedesk.com',   'MANAGER',  1),
    ('Ben Cruz',     'ben@leavedesk.com',   'EMPLOYEE', 1),
    ('Carla Reyes',  'carla@leavedesk.com', 'EMPLOYEE', 1),
    ('Dan Lim',      'dan@leavedesk.com',   'MANAGER',  2),
    ('Ella Garcia',  'ella@leavedesk.com',  'EMPLOYEE', 3);

INSERT INTO leave_requests (employee_id, leave_type, start_date, end_date, reason, status) VALUES
    (2, 'VACATION',  '2026-12-22', '2026-12-26', 'Christmas with family', 'APPROVED'),
    (3, 'SICK',      '2026-12-03', '2026-12-04', 'Flu',                   'APPROVED'),
    (3, 'VACATION',  '2027-01-10', '2027-01-14', 'Trip to Cebu',          'PENDING'),
    (5, 'EMERGENCY', '2026-12-15', '2026-12-15', 'Family emergency',      'REJECTED'),
    (2, 'SICK',      '2027-01-05', '2027-01-05', NULL,                    'PENDING');