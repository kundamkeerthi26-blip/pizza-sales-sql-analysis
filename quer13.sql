-- 13. DETEMINE THE TOP 3 ORDERED PIZZA TYPES BASED ON REVENUE FOR EACH PIZZA CATEGORY
SELECT *
FROM (
    SELECT pizza_types.category,
           pizza_types.name,
           SUM(pizzas.price * order_details.quantity) AS revenue,
           RANK() OVER(
               PARTITION BY pizza_types.category
               ORDER BY SUM(pizzas.price * order_details.quantity) DESC
           ) AS ranking
    FROM pizzas
    JOIN order_details
        ON pizzas.pizza_id = order_details.pizza_id
    JOIN pizza_types
        ON pizzas.pizza_type_id = pizza_types.pizza_type_id
    GROUP BY pizza_types.category,
             pizza_types.name
) AS ranked_pizzas
WHERE ranking <= 3;