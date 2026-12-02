CREATE DATABASE aqi_india;
USE aqi_india;

ALTER TABLE city_day MODIFY City VARCHAR(50), MODIFY Date DATE;
CREATE INDEX idx_city_date ON city_day (City, Date);

-- Test: the 10 most polluted cities
SELECT City, ROUND(AVG(AQI), 1) AS avg_aqi
FROM city_day
GROUP BY City
ORDER BY avg_aqi DESC
LIMIT 10;