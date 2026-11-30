Create database Retailers

use Retailers 

select * from online_retail

select round(Revenue,2) as Revenue from online_retail 


-- Overall Business Performance


select sum(Revenue) As Total_Revenue  , 
	   count(distinct Invoice) as Total_orders , 
	   count(distinct Customer_ID) as Total_customers , 
	   sum(Quantity) as Total_quantity_sold , 
	   sum (Revenue) / count(distinct invoice) as Average_order_value from online_retail 

where Quantity > 0 
and price > 0  


-- Top 10 Best-Selling Products


select top 10 description, sum(Revenue) as Revenue from online_retail 
group by description 
order by Revenue desc


-- Country-wise revenue

select country , sum (Revenue) as Revenue from online_Retail
group by country
order by Revenue desc 

-- Monthly revenue 

select year(invoicedate) as year ,
	   month(invoicedate) as month ,
	   sum(Revenue) as Revenue
	   
from online_Retail

group by year(invoicedate) ,
	     month(invoicedate) 

order by year , month 


-- Top 10 customers 

select top 10 customer_id , sum(Revenue) as Total_spend from online_Retail
group by customer_id 



-- Revenue Growth

with MonthlySales AS (
    select 
        DATEFROMPARTS(YEAR(InvoiceDate), MONTH(InvoiceDate), 1) AS Sales_Month,
        SUM(Revenue) AS Revenue
    FROM Online_Retail
    WHERE Quantity > 0
      AND Price > 0
    GROUP BY
        YEAR(InvoiceDate),
        MONTH(InvoiceDate)
)

select
    Sales_Month,
    Revenue,
    LAG(Revenue) OVER (
        ORDER BY Sales_Month
    ) AS Previous_Month_Revenue
FROM MonthlySales
ORDER BY Sales_Month;