-- Calculate the total revenue generated from pizza sales.
SELECT 
    ROUND(SUM(P.price * O.QUANTITY), 2) AS TOTAL_REVENEU
FROM
    pizzas AS P
        JOIN
    orders_details AS O ON P.pizza_id = O.PIZZA_ID