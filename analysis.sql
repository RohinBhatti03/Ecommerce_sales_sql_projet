#                                 show all coustmers
select name from coustmers;


#                                show all products 
select product_name from products;
#                                 show all orders with coustmers name
SELECT c.name, o.order_id
FROM coustmers c
JOIN orders o ON c.id = o.coustmer_id;
#                                  Total revenue per product
SELECT p.product_name, SUM(p.price * oi.quantity) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name;
#                                 Find most sold products 
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 1;
#                             Find top 3 customers by money spent
SELECT c.name, SUM(p.price * oi.quantity) AS money_spent
FROM coustmers c
JOIN orders o ON c.id = o.coustmer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.name
ORDER BY money_spent DESC
LIMIT 3;
#                                 Customers who never bought anything 
SELECT c.name
FROM coustmers c
LEFT JOIN orders o ON c.id = o.coustmer_id
WHERE o.order_id IS NULL;
#                                   Products never sold 
SELECT p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;
#                                       Average order value
SELECT 
SUM(p.price * oi.quantity) / COUNT(DISTINCT o.order_id) AS avg_order_value
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id;
#                            Monthly revenue trend 
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,SUM(p.price * oi.quantity) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;
#                                   Customers buying more than 3 distinct products 
SELECT c.name
FROM coustmers c
JOIN orders o ON c.id = o.coustmer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.name
HAVING COUNT(DISTINCT oi.product_id) > 3;
#                                       Revenue per category
SELECT p.category, SUM(p.price * oi.quantity) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;
#                                  Orders with multiple products 
SELECT oi.order_id, COUNT(oi.product_id) AS total_products
FROM order_items oi
GROUP BY oi.order_id
HAVING total_products > 1;

















