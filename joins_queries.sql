CREATE DATABASE Superstore;
CREATE TABLE Orders (
    OrderID VARCHAR(20) PRIMARY KEY,
    OrderDate DATE,
    ShipDate DATE,
    ShipMode VARCHAR(50),
    CustomerID VARCHAR(20),
    CustomerName VARCHAR(100),
    Segment VARCHAR(50),
    ProductID VARCHAR(20),
    ProductName VARCHAR(200),
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(4,2),
    Profit DECIMAL(10,2)
);

-- Returns Table
CREATE TABLE returns11 (
    Returnid SERIAL PRIMARY KEY,
    OrderID VARCHAR(20),
    Returned VARCHAR(10),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- People Table
CREATE TABLE People (
    PersonID SERIAL PRIMARY KEY,
    Region VARCHAR(50),
    Manager VARCHAR(100)
);

-- Sample Data for Orders
INSERT INTO Orders VALUES
('CA-2016-152156','2016-11-08','2016-11-11','Second Class','CG-12520','Claire Gute','Consumer','FUR-BO-10001798','Bookcase','Furniture','Bookcases',261.96,2,0.00,41.91),
('CA-2016-152159','2016-11-08','2016-11-11','Second Class','CG-12520','Claire Gute','Consumer','FUR-CH-10000454','Chair','Furniture','Chairs',731.94,3,0.00,219.58),
('US-2015-108966','2015-10-11','2015-10-18','Standard Class','SO-20335','Sean O\Donnell','Corporate','OFF-LA-10000240','Labels','Office Supplies','Labels',14.62,2,0.00,6.87);

-- Sample Data for Returns
INSERT INTO returns11 (OrderID, Returned) VALUES
('CA-2016-152156','Yes'),
('US-2015-108966','No');

-- Sample Data for People
INSERT INTO People (Region, Manager) VALUES
('West','Andrew Allen'),
('East','John Smith'),
('Central','Sara Johnson');
SELECT * from Superstore;
SELECT Category, SUM(Sales) AS TotalSales
FROM Orders
GROUP BY Category;
SELECT o.OrderID,CustomerName,ProductName,Returned
FROM Orders o
INNER JOIN Returns 
    ON o.OrderID = o.OrderID;
SELECT o.OrderID, o.CustomerName, o.ProductName, r.Returned
FROM Orders o
LEFT JOIN Returns r
    ON o.OrderID = r.OrderID;
SELECT ProductName, SUM(Sales) AS TotalSales
FROM Orders
GROUP BY ProductName
ORDER BY TotalSales DESC
LIMIT 1;
SELECT Category, SUM(Sales) AS TotalRevenue
FROM Orders
GROUP BY Category
ORDER BY TotalRevenue DESC;
SELECT p.Region, SUM(o.Sales) AS TotalSales
FROM Orders o
INNER JOIN People p
    ON o.Segment = p.Manager   -- adjust join condition if Region is directly in Orders
WHERE p.Region = 'West'        -- specify your region
  AND o.OrderDate BETWEEN '2016-01-01' AND '2016-12-31'  -- specify your date range
GROUP BY p.Region;
copy (
  SELECT o.OrderID, o.CustomerName, o.ProductName, r.Returned
  FROM Orders o
  LEFT JOIN Returns r ON o.OrderID = r.OrderID
) TO 'joined_output.csv' WITH CSV HEADER;

SELECT 
    o.OrderID,
    o.OrderDate,
    o.CustomerName,
    o.ProductName,
    o.Category,
    o.SubCategory,
    o.Sales,
    o.Quantity,
    o.Profit,
    r.Returned,
    p.Region,
    p.Manager
FROM Orders o
LEFT JOIN Returns r 
    ON o.OrderID = r.OrderID
LEFT JOIN People p 
    ON o.Segment = p.Manager;
copy (
  SELECT o.OrderID, o.CustomerName, o.ProductName, r.Returned
  FROM Orders o
  LEFT JOIN Returns r ON o.OrderID = r.OrderID
) TO 'D:\joined_output.csv' WITH CSV HEADER;
SELECT o.OrderID, o.CustomerName, o.ProductName, r.Returned
FROM Orders o
LEFT JOIN Returns r
    ON o.OrderID = r.OrderID;
