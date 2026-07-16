-- SQL Retail Sales Analysis - P1
Drop Table if exists retail_sales;
create table retail_sales
(
	transactions_id	INT PRIMARY KEY,
	sale_date DATE,	
	sale_time TIME,
	customer_id INT,
	gender VARCHAR(15),
	age INT,
	category VARCHAR(15),
	quantity INT,
	price_per_unit INT,
	cogs Float,
	total_sale FLOAT
);
select count(*)
from retail_sales;
 
select * from retail_sales;

-- NUll Check
select * from retail_sales
where 
transactions_id is null 
or
sale_date is null 
or
sale_time is null 
or
gender is null 
or
category is null 
or
quantity is null 
or
price_per_unit is null 
or
cogs is null 
or
total_sale is null ;
--- Data Cleaning
-- Deleting the null rows
delete from retail_sales
where 
transactions_id is null 
or
sale_date is null 
or
sale_time is null 
or
gender is null 
or
category is null 
or
quantity is null 
or
price_per_unit is null 
or
cogs is null 
or
total_sale is null ;

-- Data Exploration
-- How many sales we have?
select count(*) as total_sale from retail_sales;

-- How many unique customers we have?
select count(distinct customer_id) as total_customer from retail_sales;

-- How many categories we have?
select Distinct category from retail_sales;


-- Data Analysis & Business Key Problems & Answers

--Q1  Write a quesry to retreive all columns for sales made on '2022-11-05'
select * from retail_sales
where sale_date = '2022-11-05';

/*Q2 Write a query to retreive all transactions where the category is 'clothing'. 
The quantity sold is more than 4 in the month of nov-2022*/
Select *
from retail_sales
where category = 'Clothing'
and quantity >=4
and 
To_Char(sale_date,'YYYY-MM')= '2022-11';

--Q3 Write a query to calculate the total sales for each category.
select category, sum(total_sale),
count(*) as total_orders
from retail_sales
group by category;

--Q4 Write a query to find the average age of customer who purchased items from 'Beauty' category.
select round(avg(age),2) AVG_Age 
from retail_sales
where category = 'Beauty';

--Q5 Write a query to find all transactions where the total sales is greater than 1000.
select * from 
retail_sales
where total_sale > 1000;

--Q6 Write a query to find the total number of transaction made by each gender each category.
select count(transactions_id) as total_transactions,
gender,
category
from retail_sales
group by gender, category
order by 3;

/*( This is interviewer favority question) Q7 Write a query to calculate the average sales of each month. 
Find out best selling month in each year*/ 
-- for mySQL we can get year like- Year(sale_date)
select
year,
month,
AVG_sale from (
select 
extract(year from sale_date) as year,
extract(month from sale_date) as month,
Avg(total_sale) as AVG_sale,
rank() over (partition by extract(year from sale_date) order by Avg(total_sale) desc) as rank
from retail_sales
group by month,year )as t1
where rank = 1;

--Q8 Write a query to find top 5 customer based on highest total sales.
select customer_id, sum(total_sale) as total_sales
from retail_sales
group by 1
order by total_sales desc
limit 5;

--Q9 Write a query to find the unique number of customer who purchase items from each category.
select category, count(distinct customer_id) as customer_count
from retail_sales
group by 1;

--Q10 Write a query to create  each shift and number of orders (Ex Morning<=12 , Afternoon between 12 to 17, Evening>17.
select * from Retail_sales;
with hourly_sale as
(
Select *,
case 
	 when Extract (hour from sale_time)<12 then 'Morning'
	 when Extract (hour from sale_time) between 12 and 17 then 'Afternoon'
	 else 'Evening'
 	end as Shift
from Retail_sales
)
select shift,
count(*)
from hourly_sale
group by shift
 
-- End of project