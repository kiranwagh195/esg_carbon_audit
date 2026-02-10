--- Q1) Scope Definition: Which organizational boundaries are we defining for this audit?
SELECT 
    'Scope 2 (Electricity)' AS boundary, 
    COUNT(DISTINCT business_unit) AS total_units, 
    ROUND((SUM(kg_co2e)/1000)::numeric, 2) AS total_metric_tons 
FROM fact_energy_usage;

--- Q2) Data Integrity: How have we verified that missing values represent inactive facilities?
SELECT 
    business_unit, 
    COUNT(*) AS total_readings 
FROM fact_energy_usage 
GROUP BY business_unit 
ORDER BY total_readings ASC 
LIMIT 10;

--- Q3) Materiality: Which of these units are 'Carbon Hotspots' contributing to the majority of impact?
SELECT 
    business_unit, 
    ROUND(SUM(kg_co2e)::numeric, 2) AS total_kg 
FROM fact_energy_usage 
GROUP BY business_unit 
ORDER BY total_kg DESC 
LIMIT 5;

--- Q4) Emission Factors: How would our footprint shift if we applied regional intensity factors?
SELECT 
    business_unit, 
    ROUND((SUM(kwh_usage) * 0.311)::numeric, 2) AS current_factor_impact, 
    ROUND((SUM(kwh_usage) * 0.210)::numeric, 2) AS green_grid_impact 
FROM fact_energy_usage 
GROUP BY business_unit 
LIMIT 10;

--- Q5) Baseline Setting: How do we normalize this baseline to account for company growth (2011-2014)?
SELECT 
    EXTRACT(YEAR FROM timestamp) AS report_year, 
    ROUND(SUM(kwh_usage)::numeric, 2) AS annual_kwh 
FROM fact_energy_usage 
GROUP BY report_year 
ORDER BY report_year;

--- Q6) Operational Efficiency: Can we correlate 15-minute peaks to identify 'Peak Shaving' opportunities?
SELECT 
    EXTRACT(HOUR FROM timestamp) AS peak_hour, 
    ROUND(AVG(kw_reading)::numeric, 2) AS avg_load_kw 
FROM fact_energy_usage 
GROUP BY peak_hour 
ORDER BY avg_load_kw DESC;

--- Q7) Stakeholder Value: How does the 'Long' format improve transparency and drill-down?
SELECT 
    business_unit, 
    timestamp, 
    ROUND(kg_co2e::numeric, 4) AS kg_co2e 
FROM fact_energy_usage 
WHERE business_unit = 'MT_001' 
ORDER BY timestamp DESC 
LIMIT 10;

--- Q8) Risk Mitigation: What is our exposure to potential Carbon Taxes?
SELECT 
    business_unit, 
    ROUND(((SUM(kg_co2e)/1000) * 50)::numeric, 2) AS carbon_tax_at_50usd 
FROM fact_energy_usage 
GROUP BY business_unit 
ORDER BY carbon_tax_at_50usd DESC;

--- Q9) Benchmark Analysis: How does our energy intensity compare against industry peers?
SELECT 
    business_unit, 
    ROUND(AVG(kw_reading)::numeric, 2) AS intensity_score 
FROM fact_energy_usage 
GROUP BY business_unit 
ORDER BY intensity_score DESC;

--- Q10) Actionable Insights: What are the top three 'Low-Hanging Fruit' for immediate 5% reduction?
SELECT 
    business_unit, 
    ROUND((SUM(kg_co2e) * 0.05)::numeric, 2) AS reduction_target_5_percent_kg 
FROM fact_energy_usage 
GROUP BY business_unit 
ORDER BY reduction_target_5_percent_kg DESC 
LIMIT 10;