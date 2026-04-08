-- Write your query below


SELECT x.customer_id, x.customer_name
FROM customers x
WHERE x.customer_id IN (SELECT y.customer_id FROM orders y WHERE  y.product_name ='A' )
AND x.customer_id IN (SELECT z.customer_id FROM orders z WHERE z.product_name = 'B')
AND x.customer_id NOT IN (SELECT t.customer_id FROM orders t WHERE t.product_name = 'C')
ORDER BY x.customer_name