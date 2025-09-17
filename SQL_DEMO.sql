-- find all products
SELECT * FROM products;
-- find all products that cost $1400
SELECT * FROM products 
WHERE Price = 1400;
-- find all products that cost $11.99 or $13.99
SELECT * FROM products
WHERE Price = 11.99 || Price = 13.99;
-- find all products that do NOT cost 11.99 - using NOT
SELECT * FROM products
WHERE Price != 11.99;
-- find all products and sort them by price from greatest to least
SELECT * FROM products
ORDER BY Price DESC;
-- find all employees who don't have a middle initial
SELECT * FROM employees
WHERE MiddleInitial IS NULL;
-- find distinct product prices
SELECT DISTINCT Price FROM products
ORDER BY Price ASC;
-- find all employees whose first name starts with the letter ‘j’
SELECT * FROM employees
WHERE FirstName LIKE 'j%';
-- find all Macbooks
SELECT * FROM products
WHERE name like '%macbook%';
-- find all products that are on sale
SELECT * FROM products
WHERE OnSale = 1;
-- find the average price of all products
SELECT AVG(price) as 'Average Price' FROM products;
-- find all Geek Squad employees who don't have a middle initial
SELECT * FROM employees
WHERE MiddleInitial IS NULL and Title LIKE 'Geek Squad';
-- find all products from the products table whose stock level is in the range -- of 500 to 1200. Order by Price from least to greatest. Hint: Use the between keyword
SELECT Name, StockLevel FROM products
WHERE StockLevel >= 500 and StockLevel <= 1200
ORDER BY CAST(StockLevel as signed) DESC;  -- DATA TYPES ARE INCORRECT AND NEEDED TO BE CONVERTED TO INT

SELECT Name, StockLevel FROM products
WHERE StockLevel BETWEEN 500 and 1200
ORDER BY CAST(StockLevel as signed) DESC; -- DATA TYPES ARE INCORRECT AND NEEDED TO BE CONVERTED TO INT