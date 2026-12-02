CREATE DATABASE IF NOT EXISTS data_digger;

use data_digger;

CREATE TABLE IF NOT EXISTS Customers(
   CustomerID INT AUTO_INCREMENT PRIMARY KEY,
   Name VARCHAR(30) NOT NULL,
   Email VARCHAR(30) NOT NULL,
   Address VARCHAR(30) NOT NULL
);

INSERT INTO Customers (Name, Email, Address)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Ahmedabad'),
('Priya Patel', 'priya@gmail.com', 'Surat'),
('Amit Shah', 'amit@gmail.com', 'Vadodara'),
('Neha Verma', 'neha@gmail.com', 'Rajkot'),
('Karan Mehta', 'karan@gmail.com', 'Gandhinagar'),
('Sneha Joshi', 'sneha@gmail.com', 'Mumbai'),
('Rohan Desai', 'rohan@gmail.com', 'Pune'),
('Anjali Singh', 'anjali@gmail.com', 'Delhi'),
('Vikas Gupta', 'vikas@gmail.com', 'Jaipur'),
('Alice Dave', 'pooja@gmail.com', 'Anand');

UPDATE Customers SET Address = 'vapi' WHERE CustomerID = 2;

SELECT * FROM Customers;

SELECT * FROM Customers WHERE Name = 'Alice Dave';

DELETE FROM Customers WHERE CustomerID=107;


CREATE TABLE IF NOT EXISTS Orders(
   OrderID INT AUTO_INCREMENT PRIMARY KEY,
   OrderDate DATE,  
   CustomerID INT,
   TotalAmount DECIMAL(10,2),
   FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (OrderID ,OrderDate, CustomerID, TotalAmount)
VALUES
(101,'2026-11-05', 1, 2500.00),
(102,'2026-11-08', 2, 1500.50),
(103,'2026-11-10', 3, 3200.00),
(104,'2026-11-12', 4, 4500.75),
(105,'2026-11-15', 5, 1200.00),
(106,'2026-11-18', 6, 5600.00),
(107,'2026-10-20', 7, 2750.25),
(108,'2026-11-22', 8, 1800.00),
(109,'2026-10-25', 9, 3900.50),
(110,'2026-10-28', 10, 6200.00);

SELECT * FROM Orders;

UPDATE Orders SET TotalAmount=4010.00 WHERE OrderID=103;

DELETE FROM Orders WHERE OrderID=105;

SELECT * FROM Orders WHERE OrderDate BETWEEN '2026-11-01' AND '2026-11-30';

SELECT MAX(TotalAmount) AS MaximumAmount FROM Orders;
SELECT MIN(TotalAmount) AS MinimumPrice  FROM Orders;
SELECT AVG(TotalAmount) AS AverageAmount FROM Orders;

CREATE TABLE Products (
   ProductID INT AUTO_INCREMENT PRIMARY KEY,
   ProductName VARCHAR(25) NOT NULL,
   Price DECIMAL(10,2) NOT NULL,
   Stock INT NOT NULL
);
INSERT INTO Products (ProductName, Price, Stock) VALUES
('Laptop', 55000.00, 10),
('Smartphone', 25000.00, 20),
('Keyboard', 1200.00, 35),
('Mouse', 600.00, 50),
('Monitor', 12000.00, 15),
('Headphones', 1800.00, 30),
('Printer', 8500.00, 8),
('Tablet', 18000.00, 12),
('USB Drive', 500.00, 60),
('Webcam', 2200.00, 0);

SELECT * FROM Products ORDER BY Price DESC;

UPDATE Products SET Price=800.00 WHERE ProductName = 'Mouse';

DELETE FROM Products WHERE Stock=0;

SELECT * FROM Products WHERE  Price BETWEEN 500 AND 2000;

SELECT ProductName, MAX(Price) AS MaximumPrice FROM Products GROUP BY ProductName ;
SELECT ProductName, min(Price) AS MinimumPrice  FROM Products GROUP BY ProductName ;

CREATE TABLE Fields(
   OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
   OrderID Int,
   ProductID INT,
   Quantity INT,
   SubTotal DECIMAL (10,2),
   FOREIGN key (OrderID) REFERENCES Orders(OrderID),
   FOREIGN key(ProductID) REFERENCES Products(ProductID)  
);

INSERT INTO Fields (OrderID, ProductID, Quantity, SubTotal)
VALUES
(101, 1, 2, 500.00),
(102, 2, 1, 250.00),
(103, 3, 3, 900.00),
(104, 4, 2, 750.00),
(105, 5, 5, 1250.00),
(106, 6, 1, 600.00),
(107, 7, 4, 1600.00),
(108, 8, 2, 450.00),
(109, 9, 3, 1050.00),
(110, 10, 1, 350.00);

SELECT * FROM Fields;

SELECT SUM(SubTotal) AS Total_Revenue FROM Fields;

SELECT ProductID, MAX(Quantity) AS most_Order  FROM Fields  GROUP BY ProductID LIMIT 3;

SELECT ProductID, COUNT(Quantity) AS most_Order  FROM Fields  GROUP BY ProductID LIMIT 3;


