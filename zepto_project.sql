CREATE DATABASE zepto;
USE zepto;
CREATE TABLE zepto(
shu_id INT auto_increment PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

# DATA EXPLORATION
# count of rows

SELECT COUNT(*) FROM zepto;

# sample data

SELECT * FROM zepto
LIMIT 10;

# null values

SELECT * FROM zepto
WHERE name IS NULL
OR category IS NULL
OR mrp IS NULL
OR discountPercent IS NULL
OR availableQuantity IS NULL
OR discountedSellingPrice IS NULL
OR weightInGms IS NULL
OR outOfStock IS NULL
OR quantity IS NULL;

# diferent product categories

SELECT DISTINCT category 
FROM zepto
ORDER BY category;

# products in stock vs out of stock

SELECT outOfStock ,COUNT(shu_id)
FROM zepto
GROUP BY outOfStock;

# product names present multiple times

SELECT name, COUNT(shu_id) as "number of sku's"
FROM zepto
GROUP BY name
HAVING COUNT(shu_id)>1
ORDER BY COUNT(shu_id) DESC;

#data cleaning

#products with price = 0

SELECT * FROM zepto
WHERE mrp = 0 OR discountedSellingPrice = 0;
SET SQL_SAFE_UPDATES = 0;
DELETE FROM zepto
WHERE mrp = 0;

#convert paise to rupees
UPDATE zepto
SET mrp = mrp/100.0,
discountedSellingPrice =discountedSellingPrice/100.0;

SELECT mrp,discountedSellingPrice FROM zepto;

#Find the top 10 best-value products based on the discount percentage

SELECT DISTINCT name, mrp, discountPercent
FROM zepto 
ORDER BY discountPercent DESC
LIMIT 10;

# what are the products with high MRP but out of stock

SELECT DISTINCT name, mrp, outOfStock
FROM zepto 
WHERE outOfStock = TRUE and mrp>300
ORDER BY mrp DESC;

# caculate estimated revenue for each category

SELECT category,
SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY category 
ORDER BY total_revenue;

# Find all products where MRP is greater than ₹500 and discount is less than 10%

SELECT DISTINCT name,mrp,discountPercent
FROM zepto WHERE mrp>500 and discountPercent <10
ORDER BY mrp DESC, discountPercent DESC;

# Identify the top 5 categories offering the highest average discount percentage

SELECT category, 
AVG(discountPercent) AS average_discount
FROM zepto
GROUP BY category
ORDER BY average_discount DESC LIMIT 5;

# find the price per gram for products above 100g and sort by best value

SELECT DISTINCT name, weightInGms, discountedSellingPrice,
round(discountedSellingPrice/weightInGms,2) AS ppg
FROM zepto 
WHERE weightInGms>=100
ORDER BY ppg;

# group the products into categories like low, medium, bulk

SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
     WHEN weightInGms < 5000 THEN 'medium'
     ELSE 'bulk'
     END AS weight_category
FROM zepto;

# what is the total inventory weight per category

SELECT category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;


     


	