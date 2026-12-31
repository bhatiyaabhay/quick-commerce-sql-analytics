SELECT TOP 10 * FROM Ecommerce_Delivery_Analytics_New;

-- Row count and unique orders
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT Order_ID) AS unique_orders
FROM Ecommerce_Delivery_Analytics_New;

-- Missing values
SELECT
  COUNT(*) - COUNT(Customer_ID) AS missing_customer,
  COUNT(*) - COUNT(Order_Value_INR) AS missing_value,
  COUNT(*) - COUNT(Delivery_Time_Minutes) AS missing_time,
  COUNT(*) - COUNT(Service_Rating) AS missing_rating
FROM Ecommerce_Delivery_Analytics_New;

-- Duplicate order IDs
SELECT Order_ID, COUNT(*) AS copies
FROM Ecommerce_Delivery_Analytics_New
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- Value ranges
SELECT MIN(Order_Value_INR) AS min_value, MAX(Order_Value_INR) AS max_value,
       MIN(Delivery_Time_Minutes) AS min_time, MAX(Delivery_Time_Minutes) AS max_time
FROM Ecommerce_Delivery_Analytics_New;
