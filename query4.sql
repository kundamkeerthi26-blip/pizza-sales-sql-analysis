--4. IDENTIFIY THE MOST COMMON PIZZA SIZE ORDERED

SELECT pizzas.size, COUNT(order_details.quantity) AS total_count
FROM pizzas JOIN order_details
ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size 
ORDER BY total_count DESC;


