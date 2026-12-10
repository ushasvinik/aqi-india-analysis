SELECT c.City, c.Date, c.Month, c.PM25,
       w.temperature_2m_mean AS temp,
       w.precipitation_sum   AS rain,
       w.wind_speed_10m_max  AS wind
FROM city_day c
JOIN weather w ON c.City = w.City AND c.Date = w.Date
WHERE c.PM25 IS NOT NULL;