use northwind;
-- insert update delete
-- 1. Add a new supplier.

INSERT INTO Suppliers
    (CompanyName, ContactName, ContactTitle, Address, City, Region,
     PostalCode, Country, Phone, Fax, HomePage)
VALUES
    ('Helio Solar', 'Fatinur Rahman', 'Owner',
     '123 Street ave', 'Chicago', 'IL',
     '60601', 'USA', '312-555-6767', NULL, NULL);


-- 2. Add a new product provided by that supplier

INSERT INTO Products
    (ProductName, SupplierID, CategoryID, QuantityPerUnit,
     UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
VALUES
    ('ChatGPT Test Product',
     (SELECT SupplierID
      FROM Suppliers
      WHERE CompanyName = 'Helio Solar'),
     1,
     '1 panel x 12 ft',
     130.00,
     50,
     25,
     5,
     0);

-- 3. List all products and their suppliers.

SELECT
    Products.ProductID,
    Products.ProductName,
    Products.UnitPrice,
    Suppliers.SupplierID,
    Suppliers.CompanyName
FROM Products
JOIN Suppliers
    ON Products.SupplierID = Suppliers.SupplierID
ORDER BY Products.ProductID;


-- 4. Raise the price of your new product by 15%.

UPDATE Products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductName = 'panels'
  AND SupplierID = (
        SELECT SupplierID
        FROM Suppliers
        WHERE CompanyName = 'Helio Solar');


-- 5. List the products and prices of all products from that supplier.

SELECT
    Products.ProductID,
    Products.ProductName,
    Products.UnitPrice
FROM Products
JOIN Suppliers
    ON Products.SupplierID = Suppliers.SupplierID
WHERE Suppliers.CompanyName = 'Helio Solar'
ORDER BY Products.ProductName;


-- 6. Delete the new product.

DELETE FROM Products
WHERE ProductName = 'panels'
  AND SupplierID = (
        SELECT SupplierID
        FROM Suppliers
        WHERE CompanyName = 'Helio Solar');


-- 7. Delete the new supplier.

DELETE FROM Suppliers
WHERE CompanyName = 'Helio Solar';


-- 8. List all products.

SELECT
    ProductID,
    ProductName,
    SupplierID,
    UnitPrice
FROM Products
ORDER BY ProductID;


-- 9. List all suppliers.

SELECT
    SupplierID,
    CompanyName,
    ContactName,
    Country
FROM Suppliers
ORDER BY SupplierID;
