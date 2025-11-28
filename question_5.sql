-- List the top 5 most ordered pizza types along with their quantities. 
SELECT 
    P.name, SUM(OD.QUANTITY) AS QUANTITY_ORDER
FROM
    pizza_types AS P
        JOIN
    pizzas AS PP ON P.pizza_type_id = PP.pizza_type_id
        JOIN
    orders_details AS OD ON PP.pizza_id = OD.PIZZA_ID
GROUP BY P.name
ORDER BY QUANTITY_ORDER DESC
LIMIT 5