-- Determine the distribution of orders by hour of the day.
SELECT 
    HOUR(ORDER_TIME) AS hrs, COUNT(ORDER_ID) AS number_orders
FROM
    orders
GROUP BY hrs
