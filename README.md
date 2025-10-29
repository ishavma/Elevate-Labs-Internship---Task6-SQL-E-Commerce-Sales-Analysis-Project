
# E-Commerce Sales Analysis Project

Project Overview

This project focuses on analyzing e-commerce sales data to uncover business insights and trends using SQL. The main objectives include identifying sales performance, monthly revenue patterns, top-performing regions, and understanding customer purchasing behavior.

The dataset includes two primary tables:

Orders – Contains order-level details such as Order ID, Order Date, and State.

Details – Contains item-level details such as Quantity and Amount.

By using SQL queries, the project explores key business metrics like total orders, revenue, average order value (AOV), and monthly performance trends.

Objectives

Count the total number of orders.

Calculate total revenue generated.

Analyze monthly order volume and revenue.

Calculate the average order value (AOV) per month.

Identify top-performing states by revenue.

Find the top 3 months with the highest revenue.

Rank months by AOV to identify high-value periods.

Key Insights from Analysis

Monthly Trends: Identified how order count and revenue fluctuate over time.

Revenue Drivers: Highlighted states contributing the most to total revenue.

Customer Spending Patterns: Measured AOV to determine customer purchasing strength.

Top Months: Determined peak sales months based on total revenue.

SQL Queries Used
1️⃣ Count Total Number of Orders
SELECT COUNT(DISTINCT OrderID) AS Total_Orders FROM Orders;

2️⃣ Calculate Total Revenue
SELECT SUM(Quantity * Amount) AS Total_Revenue FROM Details;

3️⃣ Monthly Order Count
SELECT 
    MONTHNAME(OrderDate) AS Month,
    COUNT(DISTINCT OrderID) AS Total_Orders
FROM Orders
GROUP BY Month
ORDER BY Month ASC;

4️⃣ Monthly Revenue
SELECT 
    MONTHNAME(OrderDate) AS Month,
    SUM(Quantity * Amount) AS Total_Revenue
FROM Orders
INNER JOIN Details ON Orders.OrderID = Details.OrderID
GROUP BY Month
ORDER BY Month ASC;

5️⃣ Average Order Value (AOV) by Month
SELECT 
    MONTHNAME(OrderDate) AS Month,
    COUNT(DISTINCT Orders.OrderID) AS Total_Orders,
    ROUND(SUM(Quantity * Amount) / COUNT(DISTINCT Orders.OrderID)) AS Avg_Order_Value
FROM Orders
INNER JOIN Details ON Orders.OrderID = Details.OrderID
GROUP BY Month
ORDER BY Month ASC;

6️⃣ Top-Performing State by Revenue
SELECT 
    State,
    MONTHNAME(OrderDate) AS Month,
    SUM(Quantity * Amount) AS Total_Revenue
FROM Orders
INNER JOIN Details ON Orders.OrderID = Details.OrderID
GROUP BY State, Month
ORDER BY Total_Revenue DESC
LIMIT 1;

7️⃣ Top 3 Months with Highest Revenue
SELECT 
    MONTHNAME(OrderDate) AS Month,
    SUM(Quantity * Amount) AS Total_Revenue
FROM Orders
INNER JOIN Details ON Orders.OrderID = Details.OrderID
GROUP BY Month
ORDER BY Total_Revenue DESC
LIMIT 3;

8️⃣ Rank Months by AOV
WITH Rank_Table AS (
    SELECT 
        MONTHNAME(OrderDate) AS Month,
        COUNT(DISTINCT Orders.OrderID) AS Total_Orders,
        ROUND(SUM(Quantity * Amount) / COUNT(DISTINCT Orders.OrderID)) AS Avg_Order_Value
    FROM Orders
    INNER JOIN Details ON Orders.OrderID = Details.OrderID
    GROUP BY Month
)
SELECT *, 
    DENSE_RANK() OVER(ORDER BY Avg_Order_Value DESC) AS Rank_Avg_Order_Value
FROM Rank_Table;

Tools & Technologies Used

SQL (MySQL / SQL Server) – Data analysis and querying

Excel / CSV Files – Data source format


Outcome

This project demonstrates the ability to use SQL for business data analysis, helping to answer key performance questions like:

How is sales performance changing over time?

Which states and months generate the most revenue?

What is the average order value trend?

The analysis supports data-driven business decisions such as optimizing inventory, targeting high-performing markets, and identifying seasonal demand peaks.

