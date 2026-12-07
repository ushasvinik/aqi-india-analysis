
SELECT City,
       ROUND(AVG(PM25) / 60, 2)  AS pm25_x_limit,
       ROUND(AVG(PM10) / 100, 2) AS pm10_x_limit,
       ROUND(AVG(NO2) / 80, 2)   AS no2_x_limit
FROM city_day
GROUP BY City
HAVING COUNT(*) >= 365
ORDER BY pm25_x_limit DESC;