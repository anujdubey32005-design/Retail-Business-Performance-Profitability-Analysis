# Retail Business Performance & Profitability Analysis

## Project objective
Analyze transactional retail data to examine category/subcategory profitability, inventory holding periods, regional performance, and seasonal sales behavior.

## Tools
- MySQL / MySQL Workbench: data storage and SQL analysis
- Python (Pandas, NumPy, Matplotlib, Seaborn): cleaning, KPI calculations, correlation, and charts
- Tableau: interactive dashboard (build using the included guide)

## Dataset
`retail_transactions.csv` contains 1,200 transaction records from Jan 2024 to Dec 2025. It is **synthetic demonstration data created for this project**, not real company data. Columns include order date, region, category, subcategory, product, unit price, quantity, discount, sales, cost, profit, inventory days, and season. Some nullable fields are intentionally included to demonstrate data cleaning.

## Key results from this dataset
- Total sales: 647,810.31
- Total profit: 130,691.46
- Overall profit margin: 20.17%
- Number of orders: 1,200
- Average order value: 539.84
- Correlation between inventory days and row-level profit margin: -0.162

## Project workflow
1. Import the CSV into MySQL Workbench using Table Data Import Wizard.
2. Run `retail_analysis_queries.sql` to inspect data and calculate business KPIs, category margins, regional results, seasonal results, and slow-moving products.
3. Run `retail_analysis.py` or open `retail_business_analysis.ipynb` to clean missing values, calculate metrics, and generate charts.
4. Build the Tableau dashboard by following `TABLEAU_DASHBOARD_GUIDE.md`; add region, category, and season filters.
5. Use the PDF report for the written summary and recommendations.

## Recommendations
- Review products with high average inventory days; consider smaller replenishment batches and targeted promotions.
- Compare subcategory profit margins before expanding discounts.
- Plan stock and campaigns around the stronger seasons shown in the seasonal worksheet.
- Monitor category and region results monthly rather than relying only on total sales.

## Files
- `retail_transactions.csv` – dataset
- `retail_analysis_queries.sql` – MySQL schema and analysis queries
- `retail_analysis.py` – Python analysis script
- `retail_business_analysis.ipynb` – Jupyter Notebook
- `TABLEAU_DASHBOARD_GUIDE.md` – Tableau dashboard construction steps
- `Retail_Business_Performance_Report.pdf` – written report
- PNG charts – report visuals

## Important note
The provided dataset is simulated for educational demonstration. The zip includes Tableau instructions and source data, but not a native `.twb`/`.twbx` file. Create and save that workbook in Tableau Desktop/Tableau Public to submit an actual Tableau dashboard.
# Retail-Business-Performance-Profitability-Analysis
