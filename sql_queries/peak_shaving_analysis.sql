-- Identifying Peak Shaving opportunities via hourly load surges
-- Based on Query Q6 from the ESG Audit
SELECT 
    EXTRACT(HOUR FROM timestamp) AS peak_hour,
    AVG(kw_reading) AS avg_load_kw
FROM emissions_data
GROUP BY peak_hour
ORDER BY avg_load_kw DESC
LIMIT 10;