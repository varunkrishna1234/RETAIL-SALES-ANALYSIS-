select * from cleaned_sales_data;

-- Total Sales by Region

SELECT Region, SUM(Sales) AS TotalSales
FROM cleaned_sales_data
GROUP BY Region
ORDER BY TotalSales DESC;

-- Total Sales by Region

SELECT Product_Name, SUM(Sales) AS TotalSales
FROM cleaned_sales_data
GROUP BY Product_Name
ORDER BY TotalSales DESC
LIMIT 10;

-- Top 10 Products by Sales

SELECT ProductName, SUM(Sales) AS TotalSales
FROM cleaned_sales_data
GROUP BY ProductName
ORDER BY TotalSales DESC
LIMIT 10;

--  Monthly Revenue Trend

SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS Month, SUM(Sales) AS TotalSales
FROM cleaned_sales_data
GROUP BY Month
ORDER BY Month;

-- Profitability by Category

SELECT Category, SUM(Profit) AS TotalProfit
FROM cleaned_sales_data
GROUP BY Category
ORDER BY TotalProfit DESC;

-- New vs Returning Customers


SELECT Customer_ID,
       CASE 
           WHEN COUNT(Order_ID) > 1 THEN 'Returning'
           ELSE 'New'
       END AS Customer_Type,
       SUM(Sales) AS TotalSales
FROM cleaned_sales_data
GROUP BY Customer_ID;

