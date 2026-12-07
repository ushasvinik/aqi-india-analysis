SELECT City,
       ROUND(AVG(AQI), 1) AS avg_aqi,
       COUNT(*) AS days_recorded,
       ROUND(100 * AVG(AQI_Bucket IN ('Poor', 'Very Poor', 'Severe')), 1) AS pct_bad_days
FROM city_day
GROUP BY City
HAVING COUNT(*) >= 365
ORDER BY avg_aqi DESC;