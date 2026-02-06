-- Repeat offenders
SELECT d.name, COUNT(*) AS violations
FROM Drivers d
JOIN Vehicles ve ON d.driver_id = ve.driver_id
JOIN Violations v ON ve.vehicle_id = v.vehicle_id
GROUP BY d.name
HAVING COUNT(*) > 1;

-- High-risk locations
SELECT location, COUNT(*) AS total
FROM Violations
GROUP BY location
ORDER BY total DESC;

-- Risk category
SELECT d.name,
       SUM(v.fine_amount) AS total_fine,
       CASE
           WHEN SUM(v.fine_amount) > 3000 THEN 'High Risk'
           WHEN SUM(v.fine_amount) >= 1500 THEN 'Medium Risk'
           ELSE 'Low Risk'
       END AS risk_level
FROM Drivers d
JOIN Vehicles ve ON d.driver_id = ve.driver_id
JOIN Violations v ON ve.vehicle_id = v.vehicle_id
GROUP BY d.name;
