CREATE DATABASE Company;
USE Company;
-- Create a table
CREATE TABLE Employees (
    E_id INT PRIMARY KEY,
    E_name VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Salary DECIMAL(10,2),
    D_id INT
);
-- desc table schema
desc Employees; 
-- 2. ALTER
-- Used to modify the structure of an existing table.

-- A. Add a new column
ALTER TABLE Employees
ADD Email VARCHAR(100);
-- B. Modify column datatype
ALTER TABLE Employees
MODIFY Age TINYINT;
-- C. Rename a column
ALTER TABLE Employees
RENAME COLUMN E_name TO Employee_Name;
-- D. Drop a column
ALTER TABLE Employees
DROP COLUMN Email;
-- 4. TRUNCATE
-- Used to delete all records from a table while keeping its structure.
TRUNCATE TABLE Employees;
-- 5. DROP
-- Used to permanently delete a database or table
DROP TABLE Employees;
DROP DATABASE Company;