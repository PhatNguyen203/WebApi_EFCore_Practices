CREATE DATABASE SalesDB
GO

USE SalesDB
GO

-- Create Tables
CREATE TABLE dbo.Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NULL,
    Phone NVARCHAR(15) NULL,
    Address NVARCHAR(250) NULL
)

CREATE TABLE dbo.Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(250) NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    Stock INT NOT NULL
)

CREATE TABLE dbo.Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME NOT NULL DEFAULT GETDATE(),
    TotalAmount DECIMAL(18,2) NOT NULL,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
        ON DELETE CASCADE
)

CREATE TABLE dbo.OrderDetails (
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    CONSTRAINT FK_OrderDetails_Orders FOREIGN KEY (OrderID)
        REFERENCES dbo.Orders(OrderID)
        ON DELETE CASCADE,
    CONSTRAINT FK_OrderDetails_Products FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID)
        ON DELETE CASCADE
)

--Seeding Data
INSERT INTO Customers (Name, Email, Phone, Address)
VALUES
('Nguyễn Văn A', 'nva@example.com', '0901123456', 'Hà Nội'),
('Trần Thị B', 'ttb@example.com', '0912233445', 'Hồ Chí Minh'),
('Lê Văn C', 'lvc@example.com', '0987654321', 'Đà Nẵng');

INSERT INTO Products (ProductName, Price, Stock)
VALUES
('Laptop Dell XPS 15', 35000000, 10),
('iPhone 14 Pro Max', 29000000, 20),
('Chuột Logitech MX Master 3', 2500000, 30),
('Bàn phím cơ Keychron K2', 1800000, 25);

INSERT INTO Orders (CustomerID, TotalAmount, OrderDate)
VALUES
(1, 63000000,GETDATE()), -- Khách hàng Nguyễn Văn A
(2, 29000000, GETDATE()), -- Khách hàng Trần Thị B
(3, 1800000, GETDATE()); -- Khách hàng Lê Văn C

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price)
VALUES
(1, 1, 1, 35000000), -- Nguyễn Văn A mua 1 Laptop Dell XPS 15
(1, 2, 1, 29000000), -- Nguyễn Văn A mua 1 iPhone 14 Pro Max
(2, 2, 1, 29000000), -- Trần Thị B mua 1 iPhone 14 Pro Max
(3, 4, 1, 1800000); -- Lê Văn C mua 1 bàn phím Keychron K2

--Queries
SELECT * FROM dbo.Customers

SELECT * FROM dbo.Products
WHERE Price > 5000000

SELECT
c.Name,
o.OrderDate,
o.TotalAmount
FROM dbo.Orders o
JOIN dbo.Customers c ON o.CustomerID = c.CustomerID

SELECT
p.ProductName,
od.Quantity,
od.Price
FROM dbo.OrderDetails od
JOIN dbo.Products p ON od.ProductID = p.ProductID

SELECT
o.CustomerID, c.Name, SUM(o.TotalAmount)
FROM dbo.Orders o
JOIn dbo.Customers c ON o.CustomerID = c.CustomerID
GROUP BY o.CustomerID, c.Name

SELECT 
ProductID, SUM(Quantity)
FROM dbo.OrderDetails
GROUP BY ProductID

SELECT
TOP 1 (o.CustomerID), c.Name, SUM(o.TotalAmount)
FROM dbo.Orders o
JOIn dbo.Customers c ON o.CustomerID = c.CustomerID
GROUP BY o.CustomerID, c.Name
ORDER By o.CustomerID DESC

CREATE TABLE dbo.Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Role NVARCHAR(50) NOT NULL,
    Phone NVARCHAR(20) NULL
)

ALTER TABLE dbo.Orders
ADD Status NVARCHAR(50) NOT NULL DEFAULT N'Chờ duyệt'

SELECT *
FROM dbo.Orders
WHERE Status = N'Đang giao'

--4.Cập nhật lại Stock trong Products sau khi có đơn hàng mới. 
CREATE PROCEDURE sp_UpdateProductStock
    @OrderID INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE p
    SET p.Stock = p.Stock - od.Quantity
    FROM dbo.Products p
    JOIN dbo.OrderDetails od ON p.ProductID = od.ProductID
    WHERE od.OrderID = @OrderID
    AND p.Stock >= od.Quantity
END
GO
-- Cập nhật TotalAmount bằng tổng tiền các sản phẩm trong OrderDetails
CREATE PROCEDURE sp_UpdateTotalAmount
    @OrderID INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Orders
    SET TotalAmount = (
        SELECT SUM(Quantity * Price)
        FROM dbo.OrderDetails
        WHERE OrderID = @OrderID
    )
    WHERE OrderID = @OrderID;
END
GO