-- How many loyalty account holders are there in each tier? Show the tier and the count.
-- SELECT tier, COUNT(*) AS account_holders FROM loyalty_accounts
-- GROUP BY tier;

-- Show each order's ID next to the name of the restaurant it came from.
-- SELECT orders.order_id, restaurants.name
-- FROM orders JOIN restaurants 
-- ON orders.restaurant_id = restaurants.restaurant_id;

-- Show each menu item's name next to its restaurant's name.
-- select menu_items.name, restaurants.name
-- from menu_items join restaurants 
-- on menu_items.restaurant_id = restaurants.restaurant_id;

-- Show each loyalty account's tier next to the customer's name.

-- List all orders from Italian restaurants, newest first.
select orders.order_id from orders join restaurants on orders.restaurant_id = restaurants.restaurant_id
where restaurants.cuisine = 'Italian' order by orders.order_time desc;


-- Show every reward transaction with the reward's name instead of its ID.

-- How many menu items does each restaurant offer? Show the restaurant's name.

-- How many orders has each driver delivered? Show the driver's name, busiest first.\
select drivers.name, count(*) 
from drivers join orders 
on drivers.driver_id = orders.driver_id 
group by drivers.driver_id;


-- Which reward has been used the most? Show its name.

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
