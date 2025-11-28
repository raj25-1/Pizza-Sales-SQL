-- Calculate the percentage contribution of each pizza type to total revenue.
SELECT 
    pt.category,
    ROUND(SUM(p.price * od.quantity) / (SELECT 
                    ROUND(SUM(P.price * O.QUANTITY), 2) AS TOTAL_REVENEU
                FROM
                    pizzas AS P
                        JOIN
                    orders_details AS O ON P.pizza_id = O.PIZZA_ID) * 100,
            2) AS revenue
FROM
    pizza_types AS pt
        JOIN
    pizzas AS p ON pt.pizza_type_id = p.pizza_type_id
        JOIN
    orders_details AS od ON od.PIZZA_ID = p.pizza_id
GROUP BY pt.category
ORDER BY revenue DESC

