--SQL Retail sales analysis project
create database SQL_Project_Retailsales

use SQL_Project_Retailsales

-- Create TABLE
CREATE TABLE retail_sales
(
 transaction_id INT PRIMARY KEY
 sale_date DATE,	 
sale_time TIME,	
customer_id	INT,
gender	VARCHAR(15),
age	INT,
category VARCHAR(15),	
quantity	INT,
price_per_unit FLOAT,	
cogs	FLOAT,
total_sale FLOAT
)

SELECT * FROM Retail_sales

--Data cleaning
--Here we check if there are any null values in any column.
SELECT * FROM retail_sales
WHERE transaction_id is null
or
sale_time is null
or
customer_id is null
or
gender is null
or
age is null
or
category is null
or
quantity is null
or 
price_per_unit is null
or
cogs is null
or
total_sale is null

--We will delete the null values in the column
DELETE FROM Retail_sales
WHERE transaction_id is null
or
sale_time is null
or
customer_id is null
or
gender is null
or
age is null
or
category is null
or
quantity is null
or 
price_per_unit is null
or
cogs is null
or
total_sale is null



--Data Exploration

--How many sales we have in the dataset?
SELECT COUNT(*) as 'Total' FROM retail_sales

--How many unique customers we have in the dataset?
SELECT COUNT(DISTINCT customer_id) as 'Total' FROM retail_sales

--Identify all unique product categories in the dataset?
SELECT DISTINCT category FROM retail_sales


--Data Analysis & Findings

--1)Write a SQL query to retrieve all columns for sales made between 10:00 to 11:00
SELECT *
FROM retail_sales
WHERE sale_time between '10:00' and '11:00'
order by sale_time asc

--2)Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT * FROM retail_sales
WHERE total_sale > 1000

--3)Write a SQL query to find the number of unique customers who purchased items from each category
SELECT category, COUNT(DISTINCT customer_id) as cnt_unique_cs
FROM retail_sales
GROUP BY category


--4) Write a SQL query to find the top 5 customers based on the highest total sales
select top 5 * from Retail_Sales
order by total_sale desc

--5) For each category, how many purchases were made by each gender?
SELECT category, gender, COUNT(transaction_id) AS txn_count
FROM retail_sales
GROUP BY category, gender
ORDER BY category, gender

--6) Retrieve details of customers whose age is between 25 and 40 inclusive, and who have made purchases over 500.
SELECT * FROM retail_sales
WHERE age BETWEEN 25 AND 40
  AND total_sale > 500
--7)Show all transactions where category is either 'Beauty', 'Clothing', or 'Electronics', but exclude those where gender is 'Male'
 SELECT *
FROM retail_sales
WHERE category IN ('Beauty', 'Clothing', 'Electronics')
  AND gender NOT IN ('Male')

--8)Retrieve all transactions where the category contains the substring 'th' (e.g., Health, Clothing), 
--but exclude any category starting with 'Elec'
SELECT *
FROM retail_sales
WHERE category LIKE '%th%'
  AND category NOT LIKE 'Elec%'

--9)List transactions for which the customer's age is exactly one of the following values: 25, 30, 35, or 40. 
-- then, order the resulting records by total_sale in descending order, so the highest sales appear first
SELECT * FROM retail_sales
WHERE age IN (25, 30, 35, 40)
ORDER BY total_sale DESC

--10)Retrieve all transactions where total_sale is not between 200 and 500 
 --(i.e., strictly less than 200 or strictly greater than 500)
 SELECT * FROM retail_sales
WHERE total_sale NOT BETWEEN 200 AND 500
order by total_sale

--11)Find all transactions where the total_sale is less than 100 and the customer’s age is at least 40.
SELECT * FROM retail_sales
WHERE total_sale < 100
  AND age >= 40

--12)Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category
SELECT category,gender, COUNT(*) as total_trans
FROM retail_sales
GROUP BY  category,gender

 --End of project--