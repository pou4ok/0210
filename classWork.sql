USE ShopDB
GO

SELECT 
    Products.ProdID, 
    Products.Description, 
    SUM(OrderDetails.Qty) AS TotalSold
FROM 
    Products
INNER JOIN 
    OrderDetails ON Products.ProdID = OrderDetails.ProdID
GROUP BY 
    Products.ProdID, Products.Description
ORDER BY 
    TotalSold DESC;

SELECT 
    Products.ProdID, 
    Products.Description, 
    SUM(OrderDetails.TotalPrice) AS TotalSales
FROM 
    Products
INNER JOIN 
    OrderDetails ON Products.ProdID = OrderDetails.ProdID
GROUP BY 
    Products.ProdID, Products.Description;

SELECT 
    Employees.FName, 
    Employees.LName, 
    COUNT(Orders.OrderID) AS TotalOrders
FROM 
    Employees
INNER JOIN 
    Orders ON Employees.EmployeeID = Orders.EmployeeID
GROUP BY 
    Employees.FName, Employees.LName;

SELECT 
    Cities.CityName, 
    COUNT(Orders.OrderID) AS TotalOrders
FROM 
    Cities
INNER JOIN 
    Customers ON Cities.CityID = Customers.CityID
INNER JOIN 
    Orders ON Customers.CustomerID = Orders.CustomerID
GROUP BY 
    Cities.CityName;

SELECT 
    Customers.CustomerID, 
    Customers.FName, 
    Customers.LName, 
    Orders.OrderDate
FROM 
    Customers
INNER JOIN 
    Orders ON Customers.CustomerID = Orders.CustomerID
ORDER BY 
    Customers.CustomerID, Orders.OrderDate;

SELECT 
    Employees.FName AS SellerFirstName,
    Employees.LName AS SellerLastName,
    Customers.FName AS CustomerFirstName,
    Customers.LName AS CustomerLastName
FROM 
    Orders
INNER JOIN 
    Employees ON Orders.EmployeeID = Employees.EmployeeID
INNER JOIN 
    Customers ON Orders.CustomerID = Customers.CustomerID
GROUP BY 
    Employees.FName, Employees.LName, Customers.FName, Customers.LName;
