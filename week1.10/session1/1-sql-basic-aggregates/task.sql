select name, min(price) from menu_items;
select round(avg(rating),2) as AverageRating from reviews;
select count(*) as VegetarianItems from menu_items where is_vegetarian=0;
select round(sum(delivery_fee),2) as TotalDeliveryFees from orders;
select count(*) from orders where order_time like '2026-11%';
select count(distinct cuisine) as DistinctCuisines from restaurants;