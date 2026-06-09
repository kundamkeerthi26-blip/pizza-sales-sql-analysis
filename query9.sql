-- 9. GROUP THE ORDERS BY THE DATE AND CALCULATE THE AVERAGE NUMBER OF PIZZAS ORDERED PER DAY 

SELECT ROUND(AVG(total_pizzas),0)
FROM (
    SELECT orders.order_date,
           SUM(order_details.quantity) AS total_pizzas
    FROM orders
    JOIN order_details
    ON orders.order_id = order_details.order_id
    GROUP BY orders.order_date
) AS daily_orders;