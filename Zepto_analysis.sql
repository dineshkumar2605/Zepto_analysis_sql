use zepto_database;
SET SQL_SAFE_UPDATES = 0;
set autocommit=1;
create table zepto(
sku_id INT auto_increment PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp decimal(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice decimal(8,2),
weightInGms INTEGER,
outOfStock VARCHAR(10),
quantity INTEGER
);
-- Count rows
SELECT COUNT(*) FROM zepto;

-- Sample rows
SELECT * FROM zepto LIMIT 10;

-- Check for NULL values
SELECT * FROM zepto
WHERE name IS NULL
OR category IS NULL
OR mrp IS NULL
OR discountPercent IS NULL
OR discountedSellingPrice IS NULL
OR weightInGms IS NULL
OR availableQuantity IS NULL
OR outOfStock IS NULL
OR quantity IS NULL;

-- Distinct categories
SELECT DISTINCT category FROM zepto ORDER BY category;

-- In-stock vs out-of-stock count
SELECT outOfStock, COUNT(sku_id) FROM zepto GROUP BY outOfStock;

-- Product names appearing multiple times across SKUs
SELECT name, COUNT(sku_id) AS "number of SKUs"
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY COUNT(sku_id) DESC;

-- Find zero-price products
SELECT * FROM zepto WHERE mrp = 0 OR discountedSellingPrice = 0;

-- Delete zero-MRP row
DELETE FROM zepto WHERE mrp = 0;

-- Convert paise to rupees
UPDATE zepto
SET mrp = mrp / 100.0,
discountedSellingPrice = discountedSellingPrice / 100.0;
select * from zepto;
-- Top 10 best-value products by discount percentage
select distinct name,mrp,discountpercent from zepto 
order by discountpercent desc
limit 10;
-- Q2.What are the Products with High MRP but Out of Stock
SELECT DISTINCT name, mrp
FROM zepto
WHERE outOfStock = 'TRUE' AND mrp > 300
ORDER BY mrp DESC;
-- Q3.Calculate Estimated Revenue for each category
SELECT category, SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;
-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category, ROUND(AVG(discountPercent), 2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;
-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightInGms, discountedSellingPrice,
ROUND(discountedSellingPrice / weightInGms, 2) AS price_per_gram
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram;
-- Q7.Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
WHEN weightInGms < 5000 THEN 'Medium'
ELSE 'Bulk'
END AS weight_category
FROM zepto;
-- Q8.What is the Total Inventory Weight Per Category
SELECT category, SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;