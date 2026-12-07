-- W1
SELECT m.membership, COUNT(t.trip_id) AS total_trips, ROUND(SUM(t.cost), 2) AS total_cost
FROM members m
LEFT JOIN trips t ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY total_trips DESC;

-- W2
SELECT m.first_name, m.last_name, COUNT(t.trip_id) AS total_trips
FROM members m
LEFT JOIN trips t ON m.member_id = t.member_id
GROUP BY m.member_id
HAVING COUNT(t.trip_id) > 10
ORDER BY total_trips DESC, m.last_name ASC;

-- W3
SELECT t.trip_id, m.last_name, s.name, t.duration_mins
FROM members m 
LEFT JOIN trips t ON m.member_id = t.member_id
LEFT JOIN stations s ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- W4
SELECT s.name, COUNT(t.trip_id) AS total_trips
FROM stations s 
LEFT JOIN trips t ON s.station_id = t.start_station
WHERE t.start_time >= '2026-11-01' AND t.start_time < '2026-12-01'
GROUP BY s.name
HAVING COUNT(t.trip_id) > 5
ORDER BY total_trips DESC, s.name ASC;

-- W5
SELECT m.last_name, ROUND(SUM(t.cost),2) AS total_cost
FROM members m
LEFT JOIN trips t ON m.member_id = t.member_id
LEFT JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric' 
GROUP BY m.member_id
HAVING SUM(t.cost) > 50
ORDER BY total_cost DESC;