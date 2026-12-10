SELECT c.Year,
       DATEDIFF(c.Date, d.diwali_date) AS days_from_diwali,
       c.PM25
FROM city_day c
JOIN diwali d ON c.Year = d.Year
WHERE c.City = 'Delhi'
  AND DATEDIFF(c.Date, d.diwali_date) BETWEEN -30 AND 15
  AND c.PM25 IS NOT NULL
ORDER BY c.Year, days_from_diwali;
