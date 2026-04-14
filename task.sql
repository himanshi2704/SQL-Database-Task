-- Create Database
CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;

-- Create Employees Table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary INT,
    JoinDate DATE,
    City VARCHAR(50)
);

-- Insert Data
INSERT INTO Employees VALUES
(1, 'Rajesh', 'HR', 35000, '2020-01-15', 'Delhi'),
(2, 'Meena', 'IT', 50000, '2019-03-20', 'Mumbai'),
(3, 'Amit', 'Finance', 42000, '2021-07-12', 'Bangalore'),
(4, 'Neha', 'IT', 60000, '2018-11-30', 'Pune'),
(5, 'Rohan', 'HR', 30000, '2022-05-10', 'Delhi');

-- Create Departments Table
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    Department VARCHAR(50),
    Location VARCHAR(50)
);

-- Insert Data
INSERT INTO Departments VALUES
(101, 'HR', 'Delhi'),
(102, 'IT', 'Mumbai'),
(103, 'Finance', 'Bangalore');

-- 🔹 BASIC QUERIES

SELECT * FROM Employees;

SELECT Name, Salary FROM Employees WHERE Department = 'IT';

SELECT * FROM Employees WHERE JoinDate > '2020-01-01';

SELECT * FROM Employees WHERE Salary > 40000;

SELECT COUNT(*) FROM Employees;

-- 🔹 INTERMEDIATE

SELECT * FROM Employees ORDER BY Salary DESC;

SELECT MAX(Salary), MIN(Salary) FROM Employees;

SELECT Department, AVG(Salary) FROM Employees GROUP BY Department;

SELECT * FROM Employees WHERE Name LIKE 'R%';

SELECT * FROM Employees WHERE City IN ('Delhi', 'Mumbai');

-- 🔹 JOINS

SELECT E.Name, E.Department, D.Location
FROM Employees E
JOIN Departments D
ON E.Department = D.Department;

SELECT E.*
FROM Employees E
JOIN Departments D
ON E.Department = D.Department
WHERE D.Department = 'Finance';

-- 🔹 AGGREGATES

SELECT Department, COUNT(*) FROM Employees GROUP BY Department;

SELECT Department, COUNT(*) 
FROM Employees 
GROUP BY Department 
HAVING COUNT(*) > 1;

SELECT Department, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY Department
ORDER BY AvgSalary DESC
LIMIT 1;

-- 🔹 ADVANCED

-- Second Highest Salary
SELECT MAX(Salary) 
FROM Employees 
WHERE Salary < (SELECT MAX(Salary) FROM Employees);

-- LEFT JOIN (employees without department)
SELECT E.*
FROM Employees E
LEFT JOIN Departments D
ON E.Department = D.Department
WHERE D.Department IS NULL;

-- Salary between
SELECT * FROM Employees 
WHERE Salary BETWEEN 30000 AND 50000;

-- Joined in 2021
SELECT * FROM Employees 
WHERE YEAR(JoinDate) = 2021;

-- Top 3 highest salary
SELECT * FROM Employees 
ORDER BY Salary DESC 
LIMIT 3;