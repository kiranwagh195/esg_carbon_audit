🌍 Enterprise Carbon Footprint & Decarbonization Audit
📊 Operational Efficiency Platform

Figure 1: Enterprise-wide monitoring of carbon intensity and energy hotspots (2011-2014 baseline).


Executive Impact: Conducted a data-driven audit of 370 business units to establish a 2.13M MT carbon baseline. The platform identifies high-intensity "hotspots" and projects financial exposure to guide decarbonization strategies.
+4

⚙️ The Data Pipeline
This project demonstrates the ability to manage and analyze large-scale transactional datasets:

Exploration & Scale (Python):

Processed a 2.13 million row dataset using Pandas to ensure audit integrity within the 2011-2014 range.

Engineered an efficiency_tier system to classify units into Optimal (<300), At-Risk (300-350), and Critical (>350) categories.


Calculated intensity_target_delta to measure variance against the strategic 300.00 performance target.

Financial & Operational Modeling (PostgreSQL):

Modeled a Carbon Tax Liability (at $50/MT) to project financial penalties for non-compliant units.


Engineered a weighted_materiality_index to rank the 370 units by total emission volume and intensity.

Identified "Peak Shaving" opportunities by flagging load surges that exceed a unit's 90th percentile during high-demand shifts.


Visual Analytics (Power BI):

Developed a Carbon Intensity vs. Target gauge and a Peak Demand Heatmap to correlate human activity with energy spikes.


Integrated a Treemap where square size and saturation are driven by the materiality index.

🛠️ Tech Stack

Data Volume: 2.13M Rows (High-scale transactional audit).



Languages: Python (Pandas) for feature engineering, SQL (PostgreSQL) for financial risk modeling.



BI Tool: Power BI.



Domain: ESG (Environmental, Social, and Governance) & Financial Compliance.


💡 Key Audit Findings

Materiality Hotspots: The "Heavy Industrial" segment contributes 82.7% of total enterprise emissions, representing the highest ROI for green retrofitting.


Financial Exposure: Identified units MT_362 and MT_196 as primary drivers of risk, with MT_362 carrying a potential carbon tax liability of $20.5M.



Efficiency Gap: The enterprise is currently performing at an average intensity of 311.00, exceeding the strategic target of 300.00.



Peak Demand: Load surges consistently occur during Friday and Monday peak hours, identifying immediate "low-hanging fruit" for operational cost reduction.

📂 Repository Structure

carbon_audit.pbix: Interactive ESG Efficiency Platform featuring the Intensity Gauge and Peak Demand Heatmap.



notebooks/esg_cleaning.ipynb: Python logic for intensity binning, efficiency tiers, and peak hour identification.



sql_queries/: SQL scripts for Carbon Tax Exposure modeling ($50/MT) and 15-minute load surge analysis.



data/: 2011-2014 baseline transactional records (2.13M rows).



reports/: Full Enterprise Carbon Footprint & Operational Efficiency Audit report.