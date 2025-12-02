SELECT ip, COUNT(*) AS hits
FROM access_logs
GROUP BY ip
ORDER BY hits DESC
LIMIT 20;
