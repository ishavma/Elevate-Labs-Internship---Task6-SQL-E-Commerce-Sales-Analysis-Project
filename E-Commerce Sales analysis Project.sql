# Q1.Count total number of orders in the dataset.

select count(distinct orderid) AS Total_orders from orders;

# Q2.Find total revenue generated from all orders. 

select sum(Quantity*Amount) AS Total_Revenue from details;

# Q3.Find monthly order count. 

select 
       monthname(orderdate) As Month,
       count(distinct orderid) AS Total_orders 
from orders
GROUP BY Month 
order by Month asc;

# Q4.Calculate total monthly revenue.

select 
     monthname(orderdate) AS Month,
     sum(Quantity*Amount) AS Total_Revenue 
from orders
inner join details
on orders.OrderID = details.OrderID
group by Month
order by Month asc;

# Q5.Find average order value (AOV) each month.

select 
      monthname(orderdate) AS Month,
      count(distinct orders.orderid) AS Total_orders,
      round(sum(Quantity*Amount)/count(distinct orders.OrderID)) AS Avg_Order_Value 
from orders
inner join details
on orders.OrderID = details.OrderID
group by Month
order by Month asc;

# Q6.Identify the top-performing state by revenue each month.

select state,monthname(orderdate) AS Month,sum(Quantity*Amount) AS Total_Revenue from orders
inner join details
on orders.OrderID = details.OrderID
group by state, Month
order by Total_Revenue DESC
Limit 1;

# Q7.Find top 3 months with highest revenue.

select monthname(orderdate) AS Month,sum(Quantity*Amount) AS Total_Revenue from orders
inner join details
on orders.OrderID = details.OrderID
group by Month
order by Total_Revenue DESC
Limit 3;

# Q8. Rank months by average order value (AOV).

With Rank_Table AS
(select 
monthname(orderdate) AS Month,
count(distinct orders.OrderID) As Total_orders,
round(sum(Quantity*Amount)/count(distinct orders.OrderID)) AS Avg_Order_Value 
from orders
inner join details
on orders.OrderID = details.OrderID
group by Month
order by Avg_order_value DESC)
select *,dense_rank() over(order by Avg_order_value) As Rank_Avg_orders_value from Rank_table;




