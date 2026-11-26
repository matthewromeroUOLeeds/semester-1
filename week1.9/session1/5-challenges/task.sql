.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- SELECT * FROM drivers;

-- SELECT name, price FROM menu_items
-- WHERE price < 8 AND is_vegetarian=1 ORDER BY price ;

-- select name, postcode from restaurants where postcode LIKE 'LS6%' ORDER BY hygiene_rating desc;

SELECT order_id, driver_id, order_time, status FROM orders
WHERE order_time LIKE '%-10-%' AND status = 'placed';

SELECT COUNT(*) FROM orders
WHERE order_time LIKE '%21:%' OR order_time LIKE '%22:%' OR order_time LIKE '%23:%';