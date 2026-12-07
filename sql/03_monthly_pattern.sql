
SELECT City, Month, ROUND(AVG(AQI), 1) AS avg_aqi
FROM city_day
GROUP BY City, Month
ORDER BY City, Month;