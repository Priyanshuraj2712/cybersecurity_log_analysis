SELECT ip, request
FROM access_logs
WHERE request RLIKE '.*(UNION|SELECT|sleep|benchmark|%27|%22|or 1=1).*'
ORDER BY ip;
