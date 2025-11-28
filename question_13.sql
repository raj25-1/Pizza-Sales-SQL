-- Determine the top 3 most ordered pizza types based on revenue for each pizza category.
select name,revenue
from
(select category,name,revenue,
rank() over(partition by category order by revenue desc) as rn
from
(select pt.category,pt.name,sum((od.quantity*p.price)) as revenue
from pizza_types as pt
join pizzas as p
on pt.pizza_type_id = p.pizza_type_id
join orders_details as od
on od.PIZZA_ID = p.pizza_id
group by pt.category,pt.name) as a) as b
where rn <= 3

