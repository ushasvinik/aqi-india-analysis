
SELECT Region, Season,
       ROUND(AVG(AQI), 1) AS avg_aqi,
       ROUND(AVG(PM25), 1) AS avg_pm25
FROM city_day
GROUP BY Region, Season
ORDER BY Region, FIELD(Season, 'Winter', 'Summer', 'Monsoon', 'Post-monsoon');