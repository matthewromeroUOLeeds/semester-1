.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

--Return the names of the restaurants which have a hygiene rating of 5 
SELECT name FROM restaurants
WHERE  hygiene_rating = 5;

--Return the names of the restaurants which are in area LS6
SELECT name FROM restaurants
WHERE postcode LIKE 'LS6%';

--Return the names of the restaurants whose cuisine is Italian
SELECT name FROM restaurants
WHERE cuisine = 'Italian';

--Return names of either Italian or Thai restaurants whose hygiene rating is 5
SELECT name FROM restaurants
WHERE cuisine = 'Italian' OR cuisine = 'Thai' AND hygiene_rating = 5;