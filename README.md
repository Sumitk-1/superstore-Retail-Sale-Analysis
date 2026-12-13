# Superstore Retail Sales & Performance Analysis (SQL, Python, Power BI, Excel)

![Dashboard Preview](dashboard_preview.png)

## 1. Business Objective
Analyzed **9,800+ retail orders ($2.26M revenue, 4,922 unique orders)** across 4 US regions and 3 customer segments to uncover primary revenue drivers, seasonal demand spikes, and underperforming markets.

## 2. Tools & Technical Workflow
- **Excel & Power Query:** Standardized mixed date formats, calculated order delivery lead times, and built validation summaries using `XLOOKUP`, `SUMIFS`, Pivot Tables, and interactive Slicers.
- **SQL (SQLite):** Performed multi-dimensional aggregations (`GROUP BY`, `HAVING`), customer tier segmentation (`CASE WHEN`), multi-table `LEFT JOIN`s, Common Table Expressions (`WITH`), and partitioned `RANK()` window functions.
- **Python (Pandas):** Conducted data quality profiling (`.isnull().sum()`), boolean filtering, lambda feature engineering, `.groupby()` summaries, and `pd.merge()` table joins.
- **Power BI & DAX:** Built an interactive executive dashboard with custom DAX measures (`DISTINCTCOUNT`, `DIVIDE`, `CALCULATE`, `ALL`) and dynamic slicers.

## 3. Key Business Insights
- **Regional Revenue Gap:** The **West** region leads company sales at **$710.2K (31.4% of total revenue)**, whereas the **South** trails at **$389.2K (17.2%)**, highlighting a major opportunity for targeted regional promotions.
- **Product & Segment Drivers:** **Consumer** generates the highest order volume, while **Technology** (led by Phones at $327.8K) and **Furniture** (Chairs) drive the highest average order values (**$459.48 overall AOV**).
- **Q4 Seasonality:** Monthly trend analysis reveals a sharp **Q4 revenue surge (September–December)**, indicating the need for proactive inventory stocking ahead of Q4.
- **Data Quality Audit:** Identified **11 missing Postal Code records** during Python profiling and resolved mixed `DD/MM/YYYY` date formats via Power Query Locale transformations.

## 4. Actionable Recommendations
1. **Reallocate Q3 Marketing Spend to the South Region:** Launch targeted B2B and Consumer campaigns in under-indexed Southern cities to close the 14.2% revenue share gap with the West.
2. **Pre-Stock High-AOV Technology & Furniture SKUs Before September:** Align supplier procurement with the recurring Q4 demand surge to prevent stockouts on top-margin items (Phones and Chairs).
3. **Enforce CRM Postal Code Validation:** Add mandatory postal code checks at checkout to eliminate missing location data in future reporting.
