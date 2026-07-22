/*==========================================================
Dataset : Sample Superstore
Tool    : Microsoft SQL Server
Author  : Nguyen Thien Ti
==========================================================*/

USE SuperstoreDB;
GO

/*==========================================================
1. DATA EXPLORATION
==========================================================*/
/*----------------------------------------------------------
Query 1: View the first 10 records
----------------------------------------------------------*/
SELECT TOP 10 *
FROM dbo.samplesuperstore;
/*----------------------------------------------------------
Query 2: Count total records
----------------------------------------------------------*/
SELECT
    COUNT(*) AS TotalRecords
FROM dbo.samplesuperstore;


/*==========================================================
2. SALES OVERVIEW
==========================================================*/
/*----------------------------------------------------------
Query 3: Calculate Total Sales
----------------------------------------------------------*/
SELECT
    SUM(Sales) AS TotalSales
FROM dbo.samplesuperstore;
/*----------------------------------------------------------
Query 4: Calculate Total Profit
----------------------------------------------------------*/
SELECT
    SUM(Profit) AS TotalProfit
FROM dbo.samplesuperstore;
/*----------------------------------------------------------
Query 5: Count Total Orders
----------------------------------------------------------*/
SELECT
    COUNT(DISTINCT [Order_ID]) AS TotalOrders
FROM dbo.samplesuperstore;


/*==========================================================
3. CATEGORY ANALYSIS
==========================================================*/
/*----------------------------------------------------------
Query 6: Sales by Category
----------------------------------------------------------*/
SELECT
    Category,
    SUM(Sales) AS TotalSales
FROM dbo.samplesuperstore
GROUP BY Category
ORDER BY TotalSales DESC;
/*----------------------------------------------------------
Query 7: Profit by Category
----------------------------------------------------------*/
SELECT
    Category,
    SUM(Profit) AS TotalProfit
FROM dbo.samplesuperstore
GROUP BY Category
ORDER BY TotalProfit DESC;


/*==========================================================
4. PRODUCT ANALYSIS
==========================================================*/
/*----------------------------------------------------------
Query 8: Top 5 Products by Sales
----------------------------------------------------------*/
SELECT TOP 5
    [Product_Name],
    SUM(Sales) AS TotalSales
FROM dbo.samplesuperstore
GROUP BY [Product_Name]
ORDER BY TotalSales DESC;
/*----------------------------------------------------------
Query 9: Top 5 Products by Profit
----------------------------------------------------------*/
SELECT TOP 5
    [Product_Name],
    SUM(Profit) AS TotalProfit
FROM dbo.samplesuperstore
GROUP BY [Product_Name]
ORDER BY TotalProfit DESC;


/*==========================================================
5. REGION ANALYSIS
==========================================================*/
/*----------------------------------------------------------
Query 10: Sales by Region
----------------------------------------------------------*/
SELECT
    Region,
    SUM(Sales) AS TotalSales
FROM dbo.samplesuperstore
GROUP BY Region
ORDER BY TotalSales DESC;
/*----------------------------------------------------------
Query 11: Profit by Region
----------------------------------------------------------*/
SELECT
    Region,
    SUM(Profit) AS TotalProfit
FROM dbo.samplesuperstore
GROUP BY Region
ORDER BY TotalProfit DESC;


/*==========================================================
6. SEGMENT ANALYSIS
==========================================================*/
/*----------------------------------------------------------
Query 12: Sales by Segment
----------------------------------------------------------*/
SELECT
    Segment,
    SUM(Sales) AS TotalSales
FROM dbo.samplesuperstore
GROUP BY Segment
ORDER BY TotalSales DESC;


/*==========================================================
7. CUSTOMER ANALYSIS
==========================================================*/
/*----------------------------------------------------------
Query 13: Top 10 Customers by Sales
----------------------------------------------------------*/
SELECT TOP 10
    [Customer_Name],
    SUM(Sales) AS TotalSales
FROM dbo.samplesuperstore
GROUP BY [Customer_Name]
ORDER BY TotalSales DESC;


/*==========================================================
8. SUB-CATEGORY ANALYSIS
==========================================================*/
/*----------------------------------------------------------
Query 14: Total Sales by Sub-Category
----------------------------------------------------------*/
SELECT
    [Sub_Category],
    SUM(Sales) AS TotalSales
FROM dbo.samplesuperstore
GROUP BY [Sub_Category]
ORDER BY TotalSales DESC;
/*----------------------------------------------------------
Query 15: Total Profit by Sub-Category
----------------------------------------------------------*/
SELECT
    [Sub_Category],
    SUM(Profit) AS TotalProfit
FROM dbo.samplesuperstore
GROUP BY [Sub_Category]
ORDER BY TotalProfit DESC;


/*==========================================================
9. TIME ANALYSIS
==========================================================*/
/*----------------------------------------------------------
Query 16: Total Sales by Year
----------------------------------------------------------*/
SELECT
    YEAR([Order_Date]) AS OrderYear,
    SUM(Sales) AS TotalSales
FROM dbo.samplesuperstore
GROUP BY YEAR([Order_Date])
ORDER BY OrderYear ASC;


/*==========================================================
10. SHIPPING ANALYSIS
==========================================================*/
/*----------------------------------------------------------
Query 17: Total Sales by Ship Mode
----------------------------------------------------------*/
SELECT
    [Ship_Mode],
    SUM(Sales) AS TotalSales
FROM dbo.samplesuperstore
GROUP BY [Ship_Mode]
ORDER BY TotalSales DESC;