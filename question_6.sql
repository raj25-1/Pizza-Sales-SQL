-- Join the necessary tables to find the total quantity of each pizza category ordered.
SELECT 
    p.category, SUM(od.QUANTITY) AS total_quantity
FROM
    pizza_types AS p
        JOIN
    pizzas AS ps ON p.pizza_type_id = ps.pizza_type_id
        JOIN
    orders_details AS od ON od.PIZZA_ID = ps.pizza_id
GROUP BY p.category
ORDER BY total_quantity DESC