create database Employee_Attendance_and_Leave_Management_System;
use Employee_Attendance_and_Leave_Management_System;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

desc departments;

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department_id INT,
    designation VARCHAR(50),
    join_date DATE,
    salary DECIMAL(10,2),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

desc employees;

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT,
    attendance_date DATE,
    status VARCHAR(10), -- Present, Absent
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

desc Attendance;

CREATE TABLE LeaveTypes (
    leave_type_id INT PRIMARY KEY,
    leave_type VARCHAR(30),
    max_days INT
);

desc LeaveTypes;

CREATE TABLE LeaveRequests (
    leave_id INT PRIMARY KEY,
    employee_id INT,
    leave_type_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20), -- Approved, Pending, Rejected
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    FOREIGN KEY (leave_type_id) REFERENCES LeaveTypes(leave_type_id)
);

desc leaverequests;

INSERT INTO Departments VALUES
(1,'HR'), (2,'IT'), (3,'Finance');

select * from departments;

INSERT INTO Employees VALUES
(101,'Amit Sharma',2,'Developer','2022-01-10',60000),
(102,'Neha Singh',1,'HR Executive','2021-06-15',45000),
(103,'Rahul Verma',3,'Accountant','2020-03-12',50000),
(104,'Pooja Mehta',2,'Tester','2023-02-01',40000);

select * from employees;

INSERT INTO Attendance VALUES
(1,101,'2024-01-01','Present'),
(2,101,'2024-01-02','Absent'),
(3,102,'2024-01-01','Present'),
(4,103,'2024-01-01','Absent'),
(5,104,'2024-01-01','Present');

select * from attendance;

INSERT INTO LeaveTypes VALUES
(1,'Casual Leave',12),
(2,'Sick Leave',10),
(3,'Paid Leave',15);

select * from leavetypes;


INSERT INTO LeaveRequests VALUES
(1,101,1,'2024-01-05','2024-01-06','Approved'),
(2,102,2,'2024-01-10','2024-01-12','Pending'),
(3,103,3,'2024-01-15','2024-01-20','Rejected');

select * from leaverequests;

#-------------------------------------------------------------------
select * from departments;
select * from employees;
select * from attendance;
select * from leavetypes;
select * from leaverequests;

#List all employees
SELECT * FROM Employees;

#Show employee names with department
SELECT e.emp_name, d.department_name
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id;

#Count total employees
SELECT COUNT(*) AS total_employees FROM Employees;			

#List all departments
SELECT * FROM Departments;

#Show attendance records
SELECT * FROM Attendance;

#Count present days of each employee
SELECT employee_id, COUNT(*) AS present_days
FROM Attendance
WHERE status='Present'
GROUP BY employee_id;

#Employees absent on a specific date
SELECT e.emp_name
FROM Employees e
JOIN Attendance a ON e.employee_id=a.employee_id
WHERE a.attendance_date='2024-01-01'
AND a.status='Absent';

#List all leave requests
SELECT * FROM LeaveRequests;

#Show employees with approved leave
SELECT e.emp_name, l.status
FROM Employees e
JOIN LeaveRequests l ON e.employee_id=l.employee_id
WHERE l.status='Approved';

#Count leave requests by status
SELECT status, COUNT(*) AS total
FROM LeaveRequests
GROUP BY status;

#Employees who never took leave
SELECT emp_name
FROM Employees
WHERE employee_id NOT IN (
    SELECT employee_id FROM LeaveRequests
);

#Total leave days taken by each employee
SELECT employee_id,
DATEDIFF(end_date, start_date)+1 AS leave_days
FROM LeaveRequests;

#Department-wise employee count
SELECT d.department_name, COUNT(e.employee_id) AS emp_count
FROM Departments d
LEFT JOIN Employees e ON d.department_id=e.department_id
GROUP BY d.department_name;

#Employees with salary above average
SELECT emp_name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);

#Employees who were absent more than once
SELECT employee_id, COUNT(*) AS absent_days
FROM Attendance
WHERE status='Absent'
GROUP BY employee_id
HAVING COUNT(*) > 1;

#Monthly attendance report
SELECT employee_id, MONTH(attendance_date) AS month,
COUNT(*) AS working_days
FROM Attendance
GROUP BY employee_id, MONTH(attendance_date);

#Department-wise salary expense
SELECT d.department_name, SUM(e.salary) AS total_salary
FROM Employees e
JOIN Departments d ON e.department_id=d.department_id
GROUP BY d.department_name;

#Employees with pending leave requests
SELECT emp_name
FROM Employees
WHERE employee_id IN (
    SELECT employee_id FROM LeaveRequests WHERE status='Pending'
);

#Highest paid employee
SELECT emp_name, salary
FROM Employees
ORDER BY salary DESC
LIMIT 1;

#Employees joined after 2022
SELECT emp_name, join_date
FROM Employees
WHERE join_date > '2022-01-01';

#Attendance percentage of employees
SELECT employee_id,
COUNT(CASE WHEN status='Present' THEN 1 END)*100.0/COUNT(*) AS attendance_percentage
FROM Attendance
GROUP BY employee_id;

#Leave type usage count
SELECT lt.leave_type, COUNT(l.leave_id) AS usage_count
FROM LeaveTypes lt
LEFT JOIN LeaveRequests l ON lt.leave_type_id=l.leave_type_id
GROUP BY lt.leave_type;

#Employees without attendance records
SELECT emp_name
FROM Employees
WHERE employee_id NOT IN (
    SELECT employee_id FROM Attendance
);

#Most used leave type
SELECT leave_type
FROM LeaveTypes
WHERE leave_type_id = (
    SELECT leave_type_id
    FROM LeaveRequests
    GROUP BY leave_type_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

#Complete employee attendance & leave summary
SELECT e.emp_name, d.department_name, a.attendance_date, a.status, l.status AS leave_status
FROM Employees e
LEFT JOIN Departments d ON e.department_id=d.department_id
LEFT JOIN Attendance a ON e.employee_id=a.employee_id
LEFT JOIN LeaveRequests l ON e.employee_id=l.employee_id;

/*Conclusion (For Submission)

This project demonstrates SQL skills including table design, joins, subqueries, grouping, aggregate functions, and real-world HR reporting. It effectively manages employee attendance and leave records.
*/







