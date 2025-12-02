SELECT ip, COUNT(DISTINCT request) AS unique_paths
FROM access_logs
GROUP BY ip
HAVING unique_paths > 50
ORDER BY unique_paths DESC;
