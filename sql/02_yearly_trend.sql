WITH yearly AS (
    SELECT City, Year,
           ROUND(AVG(AQI), 1) AS avg_aqi,
           COUNT(*) AS days
    FROM city_day
    WHERE Year BETWEEN 2015 AND 2019
    GROUP BY City, Year
    HAVING COUNT(*) >= 200
)
SELECT City, Year, avg_aqi,
       LAG(avg_aqi) OVER (PARTITION BY City ORDER BY Year) AS prev_year_aqi,
       ROUND(100 * (avg_aqi - LAG(avg_aqi) OVER (PARTITION BY City ORDER BY Year))
             / LAG(avg_aqi) OVER (PARTITION BY City ORDER BY Year), 1) AS pct_change
FROM yearly
ORDER BY City, Year;