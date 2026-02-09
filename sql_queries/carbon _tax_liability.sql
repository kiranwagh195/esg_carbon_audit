-- Calculating projected financial penalty ($50/MT multiplier)
-- Based on Query Q8 from the ESG Audit
SELECT 
    business_unit,
    SUM(kg_co2e / 1000) * 50 AS carbon_tax_liability_usd
FROM emissions_data
GROUP BY business_unit
ORDER BY carbon_tax_liability_usd DESC;