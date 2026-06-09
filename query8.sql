--8. JOIN RELEVANT TABLES TO FIND THE CATEGORY WISE DISTRIBUTION OF PIZZAS

SELECT pizza_types.category, count(pizzas.pizza_id) AS pizzas
FROM pizza_types JOIN pizzas
ON pizzas.pizza_type_id = pizza_types.pizza_type_id
GROUP BY category