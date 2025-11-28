-- Identify the most common pizza size ordered.
SELECT 
    P.size, COUNT(OD.ORDER_DETAILS_ID) AS PIZZA_ORDERED
FROM
    pizzas AS P
        JOIN
    orders_details AS OD ON P.pizza_id = OD.PIZZA_ID
GROUP BY P.size
ORDER BY PIZZA_ORDERED DESC