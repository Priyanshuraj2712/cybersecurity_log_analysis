SELECT ip, COUNT(*) AS hits
FROM access_logs
GROUP BY ip
HAVING hits > 1000
ORDER BY hits DESC;
