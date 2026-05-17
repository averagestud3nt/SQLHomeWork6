-- USE master

CREATE DATABASE Homework

USE Homework


CREATE TABLE [Departments]
(
	[Id] INT PRIMARY KEY IDENTITY,
	[Name] NVARCHAR(50)
)

CREATE TABLE [Employees] -- Key to Departments
(
	[Id] INT PRIMARY KEY IDENTITY,
	[FirstName] NVARCHAR(50),
	[LastName] NVARCHAR(50),
	[HireDate] DATE,
	[DepartmentID] INT,
	FOREIGN KEY ([DepartmentID]) REFERENCES [Departments]([Id])
)

CREATE TABLE [Orders]  -- Key to Employees
(
	[Id] INT PRIMARY KEY IDENTITY,
	[EmployeeID] INT,
	[OrderDate] DATE,
	[Amount] DECIMAL(10, 2),
	FOREIGN KEY ([EmployeeID]) REFERENCES [Employees]([Id])
)

SELECT * FROM Departments
SELECT * FROM Employees
SELECT * FROM Orders

INSERT INTO Departments ([Name]) VALUES
('Marketing'),
('Development'),
('IT'),
('Manegment')

INSERT INTO Employees ([FirstName],[LastName],[HireDate],[DepartmentID]) VALUES
('Yutaka','Daphnée','2002-11-09',1),
('Ginevra','Daigo','1978-09-12',2),
('Onyebuchi','Ursel','2001-10-02',4),
('Koenraad','Rayan','1993-06-05',1),
('Chandra','Jéferson','1978-03-02',3),
('Masud','Tayeb','2007-07-10',4),
('Rubens','Norair','1988-08-10',3),
('Chadwick','Kristoffer','1998-10-31',2),
('Petar','Chuks','2004-11-11',2)

INSERT INTO Orders ([OrderDate],[Amount],[EmployeeID]) VALUES
('2011-05-06',7.25,1),
('2022-10-19',6.40,7),
('2017-04-23',3.60,2),
('2017-09-02',5.26,5),
('2022-06-23',8.06,8),
('2023-10-11',6.98,3),
('2009-06-28',0.04,6),
('2012-08-23',9.97,4),
('2009-06-24',6.83,9)

-- # 1
SELECT UPPER([FirstName]),UPPER([LastName]) FROM Employees
-- # 2
SELECT [FirstName], [LastName], [HireDate], [DepartmentID], DATEDIFF(YEAR, [HireDate], GETDATE()) AS [Age] FROM Employees
-- # 3
SELECT * FROM Orders
WHERE OrderDate > '2015-12-01'
-- # 4
SELECT CONCAT([FirstName],' ',[LastName]), SUM([Amount]) FROM Employees
JOIN Orders ON Orders.EmployeeId = Employees.Id
GROUP BY CONCAT([FirstName],' ',[LastName])
-- # 5
SELECT [Name],COUNT(Employees.DepartmentID) FROM Departments
JOIN Employees ON Employees.DepartmentID = Departments.Id
GROUP BY [Name]
-- # 6
SELECT AVG(DATEDIFF(DAY,OrderDate,GETDATE())) FROM Orders
-- # 7
SELECT CONCAT([FirstName],' ',[LastName]),
LEN([FirstName]) AS [FirstName Length],
LEN([LastName]) AS [LastName Length],
LEN([FirstName]) + LEN([LastName])  FROM Employees
-- # 8
SELECT FORMAT([Amount], 'C') FROM Orders
-- # 9
SELECT SUBSTRING([FirstName],1,3),SUBSTRING([LastName],1,3) FROM Employees
-- # 10
SELECT LEN(CAST([Amount] AS VARCHAR)) - CHARINDEX('.', CAST([Amount] AS VARCHAR))
FROM Orders
-- # 11
SELECT TOP 1 CONCAT([FirstName],' ',[LastName]),MAX(LEN(CONCAT([FirstName],'',[LastName]))) FROM Employees
GROUP BY CONCAT([FirstName],' ',[LastName])
-- # 12
SELECT [Name], AVG(DATEDIFF(YEAR,OrderDate,GETDATE())) FROM Departments
JOIN Employees ON Employees.DepartmentID = Departments.Id
JOIN Orders ON Orders.EmployeeId = Employees.Id
GROUP BY [Name]
-- # 13
SELECT CONCAT([FirstName],' ',[LastName]), [Amount] FROM Employees
JOIN Orders ON Orders.EmployeeId = Employees.Id
WHERE (DATEDIFF(DAY,OrderDate,GETDATE())) > 1500
-- # 14
SELECT TOP 3 CONCAT([FirstName],' ',[LastName]), [Amount] FROM Employees
JOIN Orders ON Orders.EmployeeId = Employees.Id
ORDER BY [Amount] DESC
-- # 15
SELECT CONCAT([FirstName],' ',[LastName],' : ',[Amount]) FROM Employees
JOIN Orders ON Orders.EmployeeId = Employees.Id

-- Aditional Work --

USE Homework

-- # 1
PRINT YEAR(GETDATE())
-- # 2
SELECT * FROM sys.databases WHERE Name LIKE '%SQL%'
-- # 3
CREATE TABLE Animals
(
	ID INT PRIMARY KEY IDENTITY,
	AnimalName NVARCHAR(30)
)

DROP TABLE Animals

INSERT INTO Animals VALUES
('kitty'),
('giraffe'),
('kitty'),
('elephant'),
('pigeon'),
('lion'),
('zebra'),
('kitty'),
('elephant'),
('horse'),
('kitty'),
('kitty')

UPDATE Animals
SET AnimalName = 'dog'
WHERE AnimalName = 'kitty'
-- # 4
PRINT SUBSTRING
(
'hello-jason',1,
LEN('hello-jason') - CHARINDEX('-','hello-jason')
)
-- # 5
PRINT RIGHT
('hell/oj/ason',CHARINDEX('/', REVERSE('hell/oj/ason')) - 1)
-- # 6
PRINT REPLACE(TRANSLATE('he11loW0pl53','0123456789','##########'), '#', '')
-- # 7
SELECT DATENAME(WEEKDAY,GETDATE())
-- # 8
CREATE TABLE Numbers
(
	ID INT PRIMARY KEY IDENTITY,
	Number INT
)

DROP TABLE Numbers

INSERT INTO Numbers VALUES
(1),
(4),
(10),
(11),
(3),
(6),
(14),
(5),
(9),
(3),
(5)

SELECT * FROM Numbers 
WHERE Number > 10
-- # 9
SELECT AVG(Number) FROM Numbers
-- # 10
CREATE TABLE NumbersDate
(
	ID INT PRIMARY KEY IDENTITY,
	Number INT,
	[Date] Date,
)

DROP TABLE NumbersDate

INSERT INTO NumbersDate VALUES
(1, '2022-04-20'),
(4, '2023-05-22'),
(10, '2025-10-15'),
(11, '2019-09-07'),
(3, '2020-06-11'),
(6, '2021-03-27'),
(14, '2021-09-08'),
(5, '2022-07-27'),
(9, '2019-04-18'),
(3, '2020-11-21'),
(5, '2019-08-02')

-- 01.01.2021.

SELECT SUM(Number) FROM NumbersDate
WHERE [Date] > '2021-01-01'
-- # 11
SELECT YEAR(GETDATE()), MONTH(GETDATE())
-- # 12
PRINT TRIM('      Hello     ')
-- # 13
PRINT DATEDIFF(DAY,'2026-01-01',GETDATE())
-- # 14
SELECT [Date], SUM(Number) FROM NumbersDate
GROUP BY [Date]
-- # 15
SELECT * FROM Animals

UPDATE Animals
SET AnimalName = UPPER(AnimalName)
SELECT * FROM Animals