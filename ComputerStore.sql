CREATE Database ComputerStores




CREATE TABLE Categories(
  Id INT IDENTITY(1,1) PRIMARY KEY,
  Name NVARCHAR(20)
);

CREATE TABLE Models(
  Id INT IDENTITY(1,1) PRIMARY KEY,
  Name NVARCHAR(20)
);

CREATE TABLE Products(
  Id INT IDENTITY(1,1) PRIMARY KEY,
  Name NVARCHAR(20),
  Description NVARCHAR(100),
  Price DECIMAL(10,2),
  StockCount INT,
  CategoryId INT FOREIGN KEY REFERENCES Categories(Id),
  ModelId INT FOREIGN KEY REFERENCES Models(Id)
);

CREATE TABLE Branches(
  Id INT IDENTITY(1,1) PRIMARY KEY,
  Name NVARCHAR(20),
  Location NVARCHAR(60) NOT NULL
);

CREATE TABLE Employes(
  Id INT IDENTITY(1,1) PRIMARY KEY,
  Name NVARCHAR(20),
  Surname NVARCHAR(20),
  Age INT,
  Salary DECIMAL(10,2),
  BrancId INT FOREIGN KEY REFERENCES Branches(Id)
);

CREATE TABLE Brands(
  Id INT IDENTITY(1,1) PRIMARY KEY,
  Name NVARCHAR(20)
);

CREATE TABLE Sales(
  Id INT IDENTITY(1,1) PRIMARY KEY,
  EmployeId INT FOREIGN KEY REFERENCES Employes(Id),
  BrancId INT FOREIGN KEY REFERENCES Branches(Id),
  ProductId INT FOREIGN KEY REFERENCES Products(Id),
  Saledate DATETIME2,
  Quantity INT,
  TotalAmount DECIMAL(10,2)
);

---------------------------------------------------------
-- INSERT DATA
---------------------------------------------------------

INSERT INTO Categories (Name) VALUES
('Phone'),
('Laptop'),
('Tablet'),
('Accessory');

INSERT INTO Models (Name) VALUES
('iPhone 14'),
('Samsung S23'),
('MacBook Pro'),
('Lenovo ThinkPad'),
('iPad Pro'),
('AirPods Pro');

INSERT INTO Products (Name, Description, Price, StockCount, CategoryId, ModelId) VALUES
('iPhone', 'Apple smartphone', 1200, 50, 1, 1),
('Samsung S23', 'Samsung flagship', 999, 40, 1, 2),
('MacBook Pro', 'Apple laptop', 2200, 20, 2, 3),
('ThinkPad X1', 'Lenovo business laptop', 1500, 30, 2, 4),
('iPad Pro', 'Apple tablet', 1100, 25, 3, 5),
('AirPods', 'Apple wireless', 250, 100, 4, 6);

INSERT INTO Branches (Name, Location) VALUES
('Central Store', 'Baku, Nizami street 45'),
('Ganjlik Mall', 'Baku, Ganjlik Mall 3rd floor'),
('Sumgait Store', 'Sumgait city center'),
('Ganja Branch', 'Ganja, Heydar Aliyev avenue');

INSERT INTO Employes (Name, Surname, Age, Salary, BrancId) VALUES
('Ali', 'Mammadov', 28, 800, 1),
('Leyla', 'Huseynova', 32, 900, 1),
('Rashad', 'Aliyev', 25, 750, 2),
('Nigar', 'Rahimova', 29, 850, 3),
('Eldar', 'Mustafayev', 40, 1200, 4),
('Eyyub', 'Bayramov', 40, 1200, 3),
('Fatima', 'Eliyeva', 40, 1200, 1);

INSERT INTO Brands (Name) VALUES
('Apple'),
('Samsung'),
('Lenovo'),
('Huawei');

INSERT INTO Sales (EmployeId, BrancId, ProductId, Saledate, Quantity, TotalAmount) VALUES
(1, 1, 1, '2025-01-12', 2, 2400),
(2, 1, 2, '2025-01-15', 1, 999),
(3, 2, 6, '2025-01-18', 3, 750),
(4, 3, 5, '2025-02-01', 1, 1100),
(5, 4, 3, '2025-02-10', 1, 2200),
(6, 1, 4, GETDATE(), 1, 1500),
(7, 2, 2, GETDATE(), 2, 1800);

Select * from Products


Select * from Employes

Select p.Name,p.Description,p.Price
From  Products p
Join Categories c on  c.Id=p.CategoryId


Select * from Employes Where Name='Nigar';

Select * from Employes Where Age<30;

Select p.Name,p.Description,p.Price
From  Models m
Join Products p on  p.ModelId=m.Id



SELECT 
b.Id,b.Name,
    COUNT(b.Id) AS ProductCount
   
FROM Brands b
JOin Models m on m.Id=b.Id
Left JOin Products p on p.ModelId=m.Id
Group by b.Id,b.Name



SELECT 
    b.Id AS BranchId,
    b.Name AS BranchName,
    b.Location,
    SUM(s.TotalAmount) AS TotalSales
FROM Sales s
JOIN Branches b ON b.Id = s.BrancId
WHERE MONTH(s.Saledate) = 1
GROUP BY 
    b.Id,
    b.Name,
    b.Location;




SELECT 
    s.Id,
    s.Saledate,
    s.TotalAmount, 
    SUM(s.Quantity) AS SaleProducts
FROM Sales s 
JOIN Products p ON s.ProductId = p.Id
JOIN Models m ON p.ModelId = m.Id
WHERE MONTH(s.Saledate) = 1
GROUP BY 
    s.Id,       
    s.Quantity,
    s.Saledate,
    s.TotalAmount
ORDER BY s.Id, s.TotalAmount ;




SELECT Top 1
    e.Id AS EmployeId,
    e.Name AS EmployeName,
    SUM(s.TotalAmount) AS TotalSalesAmount
FROM Sales s
JOIN Employes e ON s.EmployeId = e.Id
WHERE MONTH(s.Saledate) = 1
GROUP BY e.Id, e.Name
ORDER BY TotalSalesAmount ASC;  






SELECT 
    e.Id AS EmployeId,
    e.Name AS EmployeName,
    SUM(s.TotalAmount) AS TotalSalesAmount
FROM Sales s
JOIN Employes e ON s.EmployeId = e.Id
WHERE MONTH(s.Saledate) = 1
  AND e.Salary> 700
GROUP BY e.Id, e.Name
ORDER BY TotalSalesAmount ASC;


Select 
e.Id,e.Name,e.Surname 
From Employes e
Group by e.Id,e.Name,e.Surname
Order by e.Id


SELECT 
    p.Id,
    p.Name,
    p.Price,
    LEN(p.Name) AS NameLength
FROM Products p
ORDER BY p.Id;



SELECT TOP 1
    p.Id AS ProductID,
    p.Name AS ProductName,
    p.Price AS ProductPrice
FROM Products p
ORDER BY p.Price DESC;


SELECT TOP 1
    p.Id AS ProductID,
    p.Name AS ProductName,
    p.Price AS ProductPrice
FROM Products p
ORDER BY p.Price ASC;







SELECT 
    SUM(TotalAmount) AS CurrentMonthTotalSales
FROM Sales
WHERE MONTH(SaleDate) = MONTH(GETDATE())
  AND YEAR(SaleDate) = YEAR(GETDATE());


  
SELECT TOP 1
    s.Id AS SalesId,
    s.Saledate AS SalesDate,
    s.TotalAmount AS SalesTotalAmount
FROM Sales s
WHERE MONTH(s.Saledate) = MONTH(GETDATE())
  AND YEAR(s.Saledate) = YEAR(GETDATE())
  ORDER BY s.TotalAmount Desc;



SELECT TOP 1
    e.Id AS EmployeId,
    e.Name AS EmployeName,
    SUM(s.TotalAmount) AS TotalSales
FROM Sales s
JOIN Employes e ON e.Id = s.EmployeId
WHERE MONTH(s.SaleDate) = MONTH(GETDATE())
  AND YEAR(s.SaleDate) = YEAR(GETDATE())
GROUP BY e.Id, e.Name
ORDER BY TotalSales DESC;



SELECT 
    p.Id,
    p.Name,
    p.Price,
    CASE 
        WHEN p.Price < 1000 THEN 'Cox ucuz'
        WHEN p.Price >= 1000 AND p.Price < 2000 THEN 'Orta'
        ELSE 'Bahali'
    END AS PriceCategory
FROM Products p;


SELECT TOP 1
    e.Id AS EmployeId,
    SUM(s.TotalAmount) AS TotalSales
FROM Sales s
JOIN Employes e ON e.Id = s.EmployeId
WHERE MONTH(s.SaleDate) = MONTH(GETDATE())
  AND YEAR(s.SaleDate) = YEAR(GETDATE())
GROUP BY e.Id
ORDER BY SUM(s.TotalAmount) DESC;
 
 UPDATE Employes
SET Salary = Salary * 1.5
WHERE Id = (
    SELECT TOP 1
        e.Id
    FROM Sales s
    JOIN Employes e ON e.Id = s.EmployeId
    WHERE MONTH(s.SaleDate) = MONTH(GETDATE())
      AND YEAR(s.SaleDate) = YEAR(GETDATE())
    GROUP BY e.Id
    ORDER BY SUM(s.TotalAmount) DESC
);



Select b.Id,b.Location,b.Name
AS EmployeLocation
From Branches b
Join Employes e On b.Id=e.BrancId
Group by b.Name,b.Id,b.Location



SELECT 
    b.Id AS BranchId,
    b.Name AS BranchName,
    COUNT( s.ProductId) AS ProductCount
FROM Branches b
LEFT JOIN Sales s ON s.BrancId = b.Id
GROUP BY b.Id, b.Name;



SELECT
    e.Id AS EmployeId,
    e.Name AS EmployeName,
    SUM(s.TotalAmount) AS TotalSales
FROM Sales s
JOIN Employes e ON e.Id = s.EmployeId
WHERE MONTH(s.SaleDate) = MONTH(GETDATE())
  AND YEAR(s.SaleDate) = YEAR(GETDATE())
GROUP BY e.Id, e.Name
ORDER BY TotalSales DESC;



SELECT
    SUM(s.TotalAmount) AS TotalSales
FROM Sales s
WHERE YEAR(s.SaleDate) = 2025
  AND MONTH(s.SaleDate) = 1;  




  SELECT
    s.Id AS SalesId,
    b.Name AS BrancName,
    b.Location,
    SUM(s.TotalAmount) AS TotalSales
FROM Sales s
JOIN Branches b ON b.Id = s.BrancId
WHERE MONTH(s.SaleDate) = MONTH(GETDATE())
  AND YEAR(s.SaleDate) = YEAR(GETDATE())
GROUP BY s.Id, b.Name,b.Location
ORDER BY s.Id,TotalSales DESC;


