
CREATE DATABASE CompanyDB;
GO

USE CompanyDB;
GO

-- 1.Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal
CREATE TABLE Employees (
    ID      INT,
    Name    VARCHAR(100),
    Salary  DECIMAL(10,2)
);
GO

-- 2.Add a new column named "Department" to the "Employees" table with data type varchar(50).

ALTER TABLE Employees
ADD Department VARCHAR(50);
GO

-- 3. Remove the "Salary" column from the "Employees" table.

ALTER TABLE Employees
DROP COLUMN Salary;
GO

-- 4. Rename the "Department" column in the "Employees" table to "DeptName".

EXEC sp_rename 'Employees.Department', 'DeptName', 'COLUMN';
GO

-- 5.Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).

CREATE TABLE Projects (
    ProjectID    INT,
    ProjectName  VARCHAR(100)
);
GO

-- 6.Add a primary key constraint to the "Employees" table for the "ID" column
ALTER TABLE Employees
ALTER COLUMN ID INT NOT NULL;
GO

ALTER TABLE Employees
ADD CONSTRAINT PK_Employees PRIMARY KEY (ID);
GO

-- 7.Create a foreign key relationship between the "Employees" table (referencing "ID") and the "Projects" table (referencing "ProjectID").

ALTER TABLE Projects
ALTER COLUMN ProjectID INT NOT NULL;
GO

ALTER TABLE Projects
ADD CONSTRAINT PK_Projects PRIMARY KEY (ProjectID);
GO

ALTER TABLE Employees
ADD CONSTRAINT FK_Employees_Projects
    FOREIGN KEY (ID) REFERENCES Projects(ProjectID);
GO

-- 8. Remove the foreign key relationship between "Employees" and "Projects."

ALTER TABLE Employees
DROP CONSTRAINT FK_Employees_Projects;
GO

-- 9.Add a unique constraint to the "Name" column in the "Employees" table.

ALTER TABLE Employees
ADD CONSTRAINT UQ_Employees_Name UNIQUE (Name);
GO

-- 10.Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).

CREATE TABLE Customers (
    CustomerID  INT,
    FirstName   VARCHAR(50),
    LastName    VARCHAR(50),
    Email       VARCHAR(100),
    Status      VARCHAR(20)
);
GO

-- 11Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.

ALTER TABLE Customers
ADD CONSTRAINT UQ_Customers_FullName UNIQUE (FirstName, LastName);
GO

-- 12.Add a default value of 'Active' for the "Status" column in the "Customers" table, where the default value should be applied when a new record is inserted.

ALTER TABLE Customers
ADD CONSTRAINT DF_Customers_Status DEFAULT 'Active' FOR Status;
GO

-- 13.Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).

CREATE TABLE Orders (
    OrderID      INT,
    CustomerID   INT,
    OrderDate    DATETIME,
    TotalAmount  DECIMAL(10,2)
);
GO

-- 14. Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.

ALTER TABLE Orders
ADD CONSTRAINT CK_Orders_TotalAmount CHECK (TotalAmount > 0);
GO

-- 15. Create a schema named "Sales" and move the "Orders" table into this schema.

CREATE SCHEMA Sales;
GO

ALTER SCHEMA Sales TRANSFER dbo.Orders;
GO

-- 16.Rename the "Orders" table to "SalesOrders."

EXEC sp_rename 'Sales.Orders', 'SalesOrders';
GO