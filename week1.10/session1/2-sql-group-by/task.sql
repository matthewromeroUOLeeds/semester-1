select restaurant_id, count(*) as ItemCount 
from menu_items 
group by restaurant_id 
order by ItemCount desc limit 1;