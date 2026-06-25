1. Basic SELECT

SELECT * FROM ecommerce_db;

SELECT OrderID, CustomerID, Product, TotalPrice FROM ecommerce_db;

SELECT * FROM ecommerce_db LIMIT 10;

2.-- Only delivered orders
SELECT * FROM ecommerce_db
WHERE OrderStatus = 'Delivered';

-- Orders above 1000
SELECT OrderID, Product, TotalPrice FROM ecommerce_db
WHERE TotalPrice > 1000;

-- Laptop orders that were delivered
SELECT OrderID, CustomerID, TotalPrice FROM ecommerce_db
WHERE Product = 'Laptop' AND OrderStatus = 'Delivered';

-- Cancelled OR Returned orders
SELECT OrderID, Product, OrderStatus FROM ecommerce_db
WHERE OrderStatus = 'Cancelled' OR OrderStatus = 'Returned';


3.-- Most expensive orders first
SELECT OrderID, Product, TotalPrice FROM ecommerce_db
ORDER BY TotalPrice DESC;

-- Cheapest first
SELECT OrderID, Product, TotalPrice FROM ecommerce_db
ORDER BY TotalPrice ASC;

-- Alphabetical by product
SELECT OrderID, Product, TotalPrice FROM ecommerce_db
ORDER BY Product ASC;

4.count
-- Total number of orders
SELECT COUNT(*) AS total_orders FROM ecommerce_db;

-- Orders per status
SELECT OrderStatus, COUNT(*) AS num_orders FROM ecommerce_db
GROUP BY OrderStatus
ORDER BY num_orders DESC;

-- Orders per product
SELECT Product, COUNT(*) AS num_orders FROM ecommerce_db
GROUP BY Product
ORDER BY num_orders DESC;

5.sum
-- Total revenue
SELECT SUM(TotalPrice) AS total_revenue FROM ecommerce_db;

-- Revenue per product
SELECT Product, SUM(TotalPrice) AS revenue FROM ecommerce_db
GROUP BY Product
ORDER BY revenue DESC;

-- Total units sold per product
SELECT Product, SUM(Quantity) AS total_units_sold FROM ecommerce_db
GROUP BY Product
ORDER BY total_units_sold DESC;

6.average

-- Average order value
SELECT AVG(TotalPrice) AS avg_order_value FROM ecommerce_db;

-- Average order value per product
SELECT Product, AVG(TotalPrice) AS avg_order_value FROM ecommerce_db
GROUP BY Product
ORDER BY avg_order_value DESC;

-- Average order value by payment method
SELECT PaymentMethod, AVG(TotalPrice) AS avg_value FROM ecommerce_db
GROUP BY PaymentMethod
ORDER BY avg_value DESC;

7. GROUP by-full summary
 
-- Complete sales summary by product
SELECT
    Product,
    COUNT(*) AS total_orders,
    SUM(Quantity) AS units_sold,
    SUM(TotalPrice) AS total_revenue,
    AVG(TotalPrice) AS avg_order_value
FROM ecommerce_db
GROUP BY Product
ORDER BY total_revenue DESC;

-- Orders and revenue by status
SELECT
    OrderStatus,
    COUNT(*) AS num_orders,
    SUM(TotalPrice) AS total_value
FROM ecommerce_db
GROUP BY OrderStatus
ORDER BY num_orders DESC;

-- Best referral sources
SELECT
    ReferralSource,
    COUNT(*) AS orders_generated,
    SUM(TotalPrice) AS revenue_generated
FROM ecommerce_db
GROUP BY ReferralSource
ORDER BY revenue_generated DESC;