create database retaildb;
use retaildb;

-- inner join
select o.order_id, s.store_id ,p.product_name, oi.quantity, oi.total_price
from orders o
join stores s on o.store_id = s.store_id
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id;

-- total sales
select s.store_id,s.store_name,SUM(oi.total_price) as total_sales
from orders o
join order_items oi on o.order_id = oi.order_id
join stores s on o.store_id = s.store_id
group by s.store_id,
s.store_name;

-- top 5 selling product
select p.product_id,p.product_name,sum(oi.quantity) as total_quantity_sold
from order_items oi
join products p on oi.product_id = p.product_id
group by 
    p.product_id,p.product_name
order by 
    total_quantity_sold desc
limit 5;

-- customer purchase summery
select c.customer_id,Concat(c.first_name, ' ', c.last_name) AS customer_name,count(distinct o.order_id) AS total_orders,SUM(oi.quantity) AS total_items_purchased,SUM(oi.total_price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
group by 
    c.customer_id,
    customer_name
order by total_revenue DESC;

-- customer spending segments
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(oi.total_price) AS total_spent,
    CASE
        WHEN SUM(oi.total_price) < 5000 THEN 'Low'
        WHEN SUM(oi.total_price) BETWEEN 5000 AND 20000 THEN 'Medium'
        ELSE 'High'
    END AS spending_category
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY 
    c.customer_id,
    customer_name
ORDER BY customer_id asc;

-- staff performance
SELECT staff_id, SUM(total_price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY staff_id;


-- stock alert
SELECT p.product_id,p.product_name,s.quantity 
FROM stocks s
JOIN products p ON s.product_id = p.product_id
WHERE s.quantity < 10;

CREATE TABLE customer_segments (
 customer_id INT,
 recency INT,
 frequency INT,
 monetary FLOAT,
 segment VARCHAR(50)
);