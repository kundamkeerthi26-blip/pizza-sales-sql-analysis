-- 11. CALCULATE THE PERCENTAGE CONTRIBUTION OF EACH PIZZA TYPE TO TOTAL REVENUE 

SELECT pizza_types.name,
       ROUND(
           SUM(pizzas.price * order_details.quantity) * 100 /
           (
               SELECT SUM(p.price * od.quantity)
               FROM pizzas p
               JOIN order_details od
               ON p.pizza_id = od.pizza_id
           ),
           2
       ) AS percentage_contribution
FROM pizzas
JOIN order_details
ON pizzas.pizza_id = order_details.pizza_id
JOIN pizza_types
ON pizzas.pizza_type_id = pizza_types.pizza_type_id
GROUP BY pizza_types.name
ORDER BY percentage_contribution DESC;