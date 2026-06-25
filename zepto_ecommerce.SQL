CREATE DATABASE Zepto;
USE Zepto;

DROP TABLE IF EXISTS ZEPTO_v2;

CREATE TABLE zepto_v2(

Category VARCHAR(120),
name VARCHAR(150) NOT NULL,	
mrp NUMERIC(8, 2),	
discountPercent NUMERIC(5, 2),	
availableQuantity INT, 
discountedSellingPrice NUMERIC(5, 2),	
weightInGms INT,	
outOfStock BOOLEAN,	
quantity INT
);


## Data Exploration 

## How many Row are avalvalue avaliable in this data set
SELECT COUNT(*) FROM zepto_V2;

## How many NULL avaliable in this dataset 

SELECT * FROM ZEPTO_V2
WHERE Category IS NULL
OR
name IS NULL
OR
discountPercent IS NULL
OR 
mrp IS NULL
OR 
availableQuantity IS NULL
OR
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
outOfStock IS NULL
OR 
Quantity IS NULL;


## How many different Category available in this dataset

SELECT DISTINCT Category 
FROM zepto_v2
ORDER BY Category ASC;

## How many product Stock are available in this data set 

SELECT outOfStock, COUNT(*) 
FROM zepto_v2
GROUP BY outOfStock;


## How many product names present multiple times

SELECT name, COUNT(*) AS Number_of_time
FROM zepto_v2
GROUP BY name
HAVING COUNT(*) > 1
ORDER BY COUNT(*) ASC;

## Data Cleaning

## How many products with price = 0

SELECT * FROM zepto_v2
WHERE mrp = 0 AND discountedSellingPrice = 0;


DELETE FROM zepto_v2
WHERE mrp = 0;

 ## convert paise to rupees
 UPDATE zepto_v2
SET mrp = mrp / 100.0,
discountedSellingPrice = discountedSellingPrice / 100.0;

## data analysis

## Q1. Find the top 10 best-value products based on the discount percentage.

SELECT DISTINCT * 
FROM zepto_v2
ORDER BY discountPercent DESC 
LIMIT 10 ;

## Q2.What are the Products with High MRP but Out of Stock

SELECT DISTINCT * 
FROM zepto_v2
WHERE outOfStock = TRUE AND mrp > 300
ORDER BY mrp DESC;

## Q3.Calculate Estimated Revenue for each category

SELECT Category , SUM(discountedSellingPrice * availableQuantity) AS total_revenu
FROM zepto_v2
GROUP BY Category
ORDER BY Total_revenu DESC;

Select * from zepto_v2;


## Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.

SELECT *
FROM
zepto_v2
WHERE mrp > 500 AND discountpercent < 10;

## Q5. Identify the top 5 categories offering the highest average discount percentage.

SELECT DISTINCT Category, AVG(disCountpercent) AS AVG_discount
FROM zepto_v2
GROUP BY Category
ORDER BY AVG_discount DESC
LIMIT 5;


## Q6. Find the price per gram for products above 100g and sort by best value.

SELECT DISTINCT name, weightInGms, discountedsellingprice ,
ROUND(discountedsellingprice/weightInGms, 2) AS price_per_Gram
FROM ZEPTO_V2
WHERE weightInGms >= 100 
ORDER BY price_per_Gram;

## Q7.Group the products into categories like Low, Medium, Bulk.

SELECT DISTINCT name, weightInGms ,
CASE 
WHEN weightInGms < 1000 THEN 'LOW'
WHEN weightInGms > 5000 THEN 'Medium'
ELSE 'Bulk'
END AS weight_category
FROM zepto_v2
ORDER BY weight_category ASC; 


## Q8.What is the Total Inventory Weight Per Category 

SELECT Category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto_v2
GROUP BY Category
ORDER BY total_weight DESC;
