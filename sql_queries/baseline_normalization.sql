-- Normalizing baseline to account for growth (2011-2014)
-- Based on Query Q5 from the ESG Audit
SELECT 
    EXTRACT(YEAR FROM timestamp) AS report_year,
    SUM(kw_reading) AS annual_kwh
FROM emissions_data
WHERE timestamp BETWEEN '2011-01-01' AND '2014-12-31'
GROUP BY report_year
ORDER BY report_year;