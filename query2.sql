-- 2. CALCULATE TOTAL REVENUE GENERATED FROM PIZZA SALES

SELECT ROUND(SUM(pizzas.price * order_details.quantity), 2) AS total_revenue
FROM pizzas JOIN order_details
ON pizzas.pizza_id = order_details.pizza_id;