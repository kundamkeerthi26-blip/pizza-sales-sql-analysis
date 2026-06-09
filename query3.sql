-- 3. IDENTIFY THE HIGHEST PRICED PIZZA

SELECT pizzas.pizza_id, pizza_types.name, pizzas.price
FROM pizza_types join pizzas
ON pizzas.pizza_type_id = pizza_types.pizza_type_id
ORDER BY pizzas.price DESC LIMIT 1; 
