-- Consulta 1: número de viajes por compañía
SELECT
    company_name,
    count(company_name) AS trips_amount
FROM 
    cabs
    INNER JOIN trips ON trips.cab_id = cabs.cab_id
WHERE
     CAST( trips.start_ts AS DATE) IN ('2017-11-15', '2017-11-16')
GROUP BY
    company_name
ORDER BY
    trips_amount DESC;

-- Consulta 2: compañías con Yellow o Blue
SELECT
    company_name,
    count(company_name) AS trips_amount
FROM 
    cabs
    INNER JOIN trips ON trips.cab_id = cabs.cab_id
WHERE
    (company_name LIKE '%Yellow%' OR company_name LIKE '%Blue%') AND
     CAST( trips.start_ts AS DATE) BETWEEN '2017-11-1' AND '2017-11-7'
GROUP BY
    company_name;

-- Consulta 3: clasificación de compañías
SELECT
    CASE WHEN  company_name NOT IN ('Flash Cab', 'Taxi Affiliation Services') THEN 'Other'
    ELSE company_name END AS company,
    count(company_name) AS trips_amount
FROM 
    cabs
    INNER JOIN trips ON trips.cab_id = cabs.cab_id
WHERE
     CAST( trips.start_ts AS DATE) BETWEEN '2017-11-1' AND '2017-11-7'
GROUP BY
    company
ORDER BY
    trips_amount DESC;

-- Consulta 4: identificadores de Loop y O'Hare
SELECT 
   *
FROM
    neighborhoods
WHERE
    name LIKE '%Hare' OR name LIKE 'Loop';

-- Consulta 5: clasificación de las condiciones climáticas
SELECT
    ts,
    CASE WHEN  description LIKE '%rain%' THEN 'Bad'
    WHEN description LIKE '%storm%' THEN 'Bad'
    ELSE 'Good' END AS weather_conditions
FROM
    weather_records;

-- Consulta 6: viajes Loop → O'Hare según clima
SELECT
    start_ts,
    CASE WHEN  weather_records.description LIKE '%rain%' THEN 'Bad'
    WHEN weather_records.description LIKE '%storm%' THEN 'Bad'
    ELSE 'Good' END AS weather_conditions,
    duration_seconds
FROM
    trips
    INNER JOIN weather_records ON weather_records.ts = trips.start_ts
WHERE
    pickup_location_id = 50
    AND dropoff_location_id = 63
    AND EXTRACT(DOW FROM trips.start_ts) = 6
ORDER BY trip_id;