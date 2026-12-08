-- W1
SELECT m.membership, COUNT(*) AS trips_taken, ROUND(SUM(t.cost), 2) AS total_cost
FROM members m JOIN trips t
ON m.member_id = t.member_id
GROUP BY membership
ORDER BY trips_taken DESC;

-- W2
SELECT m.first_name, m.last_name, COUNT(*) AS trips
FROM members m JOIN trips t
ON m.member_id = t.member_id
GROUP BY t.member_id
HAVING trips > 10
ORDER BY trips DESC, m.last_name ASC;

-- W3
SELECT t.trip_id, m.last_name, s.name, t.duration_mins
FROM trips t 
JOIN members m ON t.member_id = m.member_id
JOIN stations s ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY duration_mins DESC;

-- W4
SELECT s.name, COUNT(*) as trips
FROM stations s JOIN trips t
ON s.station_id = t.start_station
WHERE t.start_time LIKE '2026-11-%'
GROUP BY t.start_station
HAVING trips > 5
ORDER BY trips DESC, s.name ASC;


-- W5
SELECT m.last_name, ROUND(SUM(t.cost), 2) AS spent
FROM trips t 
JOIN members m ON t.member_id = m.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id
HAVING spent > 50
ORDER BY spent DESC;
