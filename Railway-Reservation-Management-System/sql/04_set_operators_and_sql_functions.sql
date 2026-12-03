-- Set operators and SQL functions queries

-- 1. Find the station names that are either source stations or destination stations of trains.
SELECT station_name FROM station WHERE station_id IN(
    SELECT source_station FROM train)
UNION
SELECT station_name FROM station WHERE station_id IN(
    SELECT destination_station FROM train);

-- 2. Find the station IDs that are both source and destination stations of trains.
SELECT source_station FROM train
INTERSECT
SELECT destination_station FROM train;

-- 3. Find the station IDs that are source stations but are not destination stations.
SELECT station_name FROM station WHERE station_id IN(
    SELECT source_station FROM train)
MINUS
SELECT station_name FROM station WHERE station_id IN(
    SELECT destination_station FROM train);

-- 4. Find the total number of passengers registered in the system.
SELECT COUNT(*) FROM passenger;

-- 5. Find the average fare of all reservations.
SELECT AVG(fare) FROM reservation;

-- 6. Find the highest fare among all reservations.
SELECT MAX(fare) FROM reservation;
