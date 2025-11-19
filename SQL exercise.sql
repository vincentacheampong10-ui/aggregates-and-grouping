use northwind;

-- 1  How many suppliers are there? Use a query!
SELECT COUNT(*) 
FROM suppliers;

-- 2 What is the sum of all the employee's salaries?
SELECT SUM(salary)
FROM employees;

-- 3  What is the price of the cheapest item that Northwind sells?
SELECT min(UnitPrice)
FROM products;

-- 4  What is the average price of items that Northwind sells?
SELECT AVG(unitPrice) as avaragePrice
FROM products;

-- 5  What is the price of the most expensive item that Northwind sells?
SELECT max(UnitPrice) as mostExpensive
FROM products;

-- 6 What is the supplier ID of each supplier and the number of items they
--- supply? You can answer this query by only looking at the Products table.
SELECT SupplierID, count(*)
FROM products
 GROUP BY SupplierID;
 
 -- 7  What is the category ID of each category and the average price of each item
--- in the category? You can answer this query by only looking at the Products
--- table.
 SELECT CategoryID, avg(unitPrice)
 FROM products
GROUP BY CategoryID;

-- 8 For suppliers that provide at least 5 items to Northwind, what is the
-- supplier ID of each supplier and the number of items they supply? You
-- can answer this query by only looking at the Products table.
SELECT supplierID, count(ProductID)
FROM products
GROUP BY supplierID
Having count(productName)>=5;