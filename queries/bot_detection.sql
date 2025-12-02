SELECT ip, useragent, COUNT(*) AS hits
FROM access_logs
WHERE useragent LIKE '%bot%' 
   OR useragent LIKE '%crawler%'
GROUP BY ip, useragent
ORDER BY hits DESC;
