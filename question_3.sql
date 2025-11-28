-- Identify the highest-priced pizza.
SELECT 
    PT.name, P.price
FROM
    pizza_types AS PT
        JOIN
    pizzas AS P ON PT.pizza_type_id = P.pizza_type_id
ORDER BY P.price DESC
LIMIT 1;
