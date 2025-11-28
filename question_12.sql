-- Analyze the cumulative revenue generated over time.
select order_date,sum(revenue) over(order by order_date) as cumulative_revenue
from 
(select o.ORDER_DATE,sum(od.QUANTITY*p.price) as revenue
from pizzas as p
join orders_details as od
on p.PIZZA_ID = od.PIZZA_ID
join orders as o
on o.ORDER_ID = od.ORDER_ID
group by o.ORDER_DATE) as sales;
