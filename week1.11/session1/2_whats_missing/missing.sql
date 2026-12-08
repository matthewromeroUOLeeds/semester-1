-- SELECT o.restaurant_id FROM orders o LEFT JOIN menu_items mi
-- ON o.order_id = mi.restaurant_id
-- WHERE mi.restaurant_id IS NULL;


-- select c.customer_id, c.name, c.email from customers c LEFT JOIN loyalty_accounts la
-- on c.customer_id = la.customer_id
-- where la.customer_id is null;

-- Which gold-tier customers have never used a single reward? 
-- I'd like their names so we can remind them about their benefits.

select c.customer_id, o.order_id from orders o left join reward_transactions rt
on o.order_id = rt.order_id
join customers c join orders o
on c.order_id = o.order_id
where rt.order_id is null;

