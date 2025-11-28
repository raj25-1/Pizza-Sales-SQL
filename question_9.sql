-- Group the orders by date and calculate the average number of pizzas ordered per day.
SELECT 
    ROUND(AVG(pizza_ordered)) as AVG_NUM_PIZZA
FROM
    (SELECT 
        ORDER_DATE, SUM(quantity) AS pizza_ordered
    FROM
        orders AS o
    JOIN orders_details AS od ON o.ORDER_ID = od.ORDER_ID
    GROUP BY ORDER_DATE) AS order_quantity;
