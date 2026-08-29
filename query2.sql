USE master;
GO
DROP DATABASE IF EXISTS CompanyDB;
GO
CREATE DATABASE CompanyDB;
GO
USE CompanyDB;
GO
--1 Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal).

CREATE TABLE Employees (
    ID INT, 
    Name VARCHAR(100),
    Salary DECIMAL(10, 2)
);
--2 Add a new column named "Department" to the "Employees" table with data type varchar(50).
ALTER TABLE Employees 
ADD Department VARCHAR(50);

--3 Remove the "Salary" column from the "Employees" table.
ALTER TABLE Employees
DROP COLUMN Salary;

--4 Rename the "Department" column in the "Employees" table to "DeptName".
EXEC sp_rename 'Employees.Department','DeptName','COLUMN';

--5 Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100)
);
--6 Add a primary key constraint to the "Employees" table for the "ID" column.
ALTER TABLE Employees ALTER COLUMN ID INT NOT NULL;
GO
ALTER TABLE Employees
ADD CONSTRAINT PK_Employees_ID PRIMARY KEY (ID);

--7 Create a foreign key relationship between the "Employees" table (referencing "ID") and the "Projects" table (referencing "ProjectID").
ALTER TABLE Employees
ADD ProjectID INT;
GO
ALTER TABLE Employees
ADD CONSTRAINT FK_Employees_Projects 
FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID);

--8 Remove the foreign key relationship between "Employees" and "Projects."
ALTER TABLE Employees
DROP CONSTRAINT FK_Employees_Projects;

--9 Add a unique constraint to the "Name" column in the "Employees" table.
ALTER TABLE Employees
ADD CONSTRAINT UQ_Employee_Name UNIQUE (Name);

--10 Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Status VARCHAR(20)
);
--11 Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
ALTER TABLE Customers
ADD CONSTRAINT UQ_Customer_FullName UNIQUE (FirstName, LastName);
--12 Add a default value of 'Active' for the "Status" column in the "Customers" table, where the default value should be applied when a new record is inserted.
ALTER TABLE Customers
ADD CONSTRAINT DF_Customer_Status DEFAULT 'Active' FOR Status;
--13 Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATETIME,
    TotalAmount DECIMAL(10, 2)
);
--14 Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.
ALTER TABLE Orders
ADD CONSTRAINT CHK_TotalAmount_Positive CHECK (TotalAmount > 0);
--15 Create a schema named "Sales" and move the "Orders" table into this schema.
go
CREATE SCHEMA Sales;
GO
ALTER SCHEMA Sales TRANSFER dbo.Orders;

--16 Rename the "Orders" table to "SalesOrders."
EXEC sp_rename 'Sales.Orders', 'SalesOrders';

----------------------------------------------------------------------------------------------------

ALTER TABLE Employees ADD Salary DECIMAL(10, 2);
GO

-- 1. Select all columns from the "Employees" table.
SELECT * FROM Employees;

-- 2. Select only the "Name" and "Salary" columns from the "Employees" table.
SELECT Name, Salary FROM Employees;

-- 3. Select distinct values of the "DeptName" column from the "Employees" table.
SELECT DISTINCT DeptName FROM Employees;

-- 4. Select the top 5 records from the "Employees" table.
SELECT TOP 5 * FROM Employees;

-- 5. Select all records from the "Employees" table, ordered by the "Salary" column in descending order.
SELECT * FROM Employees ORDER BY Salary DESC;

-- 6. Select the first 10 records from the "Employees" table, starting from the third record.
SELECT * FROM Employees ORDER BY ID OFFSET 2 ROWS FETCH NEXT 10 ROWS ONLY;

-- 7. Select the average salary from the "Employees" table. (search on it)
SELECT AVG(Salary) AS AverageSalary FROM Employees;

-- 8. Select the maximum and minimum salaries from the "Employees" table. (search on it)
SELECT MAX(Salary) AS MaxSalary, MIN(Salary) AS MinSalary FROM Employees;

-- 9. Select the top 3 highest salaries from the "Employees" table.
SELECT TOP 3 Salary FROM Employees ORDER BY Salary DESC;

-- 10. Select all records from the "Employees" table, ordered by "Name" in ascending order.
SELECT * FROM Employees ORDER BY Name ASC;

-- 11. Select the first 5 records from the "Employees" table, starting from the second record, ordered by "Salary" in descending order.
SELECT * FROM Employees ORDER BY Salary DESC OFFSET 1 ROWS FETCH NEXT 5 ROWS ONLY;

-- 12. Select the sum of all salaries from the "Employees" table. (search on it)
SELECT SUM(Salary) AS TotalSalary FROM Employees;

-- 13. Select records from the "Employees" table where the "Salary" is between 40000 and 60000, ordered by "Salary" in ascending order.
SELECT * FROM Employees WHERE Salary BETWEEN 40000 AND 60000 ORDER BY Salary ASC;

