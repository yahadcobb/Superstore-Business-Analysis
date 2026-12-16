# Superstore Sales and Profitability Analysis

**Identifying Business Performance Trends and Opportunities for Improvement**

## Project Overview

This project examines 9,994 sales records from the Sample Superstore dataset (2014–2017) to understand sales, profitability, and opportunities for improvement. I used R for data preparation and analysis, ggplot2 for visualizations, and Power BI to build an interactive two-page report.

The main business question was: **Where is Superstore losing money, and what opportunities could improve profitability without hurting sales?**

## Business Objectives

- Evaluate sales, profit, and profit margins.
- Identify underperforming product categories and products.
- Examine how discounts relate to profitability.
- Compare results across regions, states, and customer segments.
- Explore yearly and monthly sales trends.
- Recommend practical next steps based on the evidence.

## Tools Used

- **R and RStudio:** Data validation, calculations, and business analysis
- **ggplot2:** Five analytical charts
- **Power BI:** Interactive two-page business dashboard

## Dataset

- **Source:** Sample Superstore
- **Period:** 2014–2017
- **Size:** 9,994 records and 21 original columns
- **Validation:** No missing values or completely identical rows after correcting the CSV import settings

The import uses `comment.char = ""` so `#` characters in product names are not misread as comments.

## Key Findings

1. **High sales did not always mean high profits.** Furniture generated about **$742,000** in sales but had a profit margin of only **2.49%**, compared with **17.40%** for Technology and **17.04%** for Office Supplies.
2. **Tables and Bookcases reduced Furniture profitability.** These subcategories generated approximately **$21,198** in combined losses.
3. **Higher Furniture discounts were associated with lower margins.** Furniture transactions with discounts above 30% had an overall margin of **-45.76%**. This relationship does not prove causation.
4. **Texas and Illinois deserve closer review.** Their Furniture transactions generated approximately **$19,512** in combined losses.
5. **Customer groups performed differently.** Consumer generated the most sales, while Home Office had the highest profit margin (**14.03%**) and average order value (**$472.67**).
6. **Sales and profits grew overall from 2014 to 2017.** Annual sales peaked in 2017; the highest-sales month each year fell between September and December.

## Business Recommendations

1. **Review Furniture discounting**, especially transactions discounted more than 20%; test changes before applying them broadly.
2. **Investigate underperforming Furniture products**, especially Tables and Bookcases, considering pricing, costs, and customer demand.
3. **Prioritize Texas and Illinois** for targeted Furniture profitability reviews and measured improvement tests.

These are recommendations for investigation, not proof that discounts caused the losses.

## Visualizations

### Total Sales by Product Category
![Total sales by product category](visualizations/sales_by_category.png)

### Profit Margin by Product Category
![Profit margin by product category](visualizations/profit_margin_by_category.png)

### Furniture Profit Margin by Discount Level
![Furniture discount profitability](visualizations/furniture_discount_profitability.png)

### Profit Margin by Region
![Regional profitability](visualizations/regional_profitability.png)

### Monthly Sales Trends
![Monthly sales trends](visualizations/monthly_sales_trends.png)

## Power BI Dashboard

The [Power BI report](dashboard/Superstore_Business_Analytics.pbix) contains two pages with six KPI cards, five interactive charts, and three slicers. Open the `.pbix` file in Power BI Desktop to explore it.

## Project Files

- [Original dataset](data/Sample%20-%20Superstore.csv)
- [R analysis script](scripts/Superstore%20Analysis.R)
- [Five R charts](visualizations/)
- [Power BI dashboard](dashboard/Superstore_Business_Analytics.pbix)
- [Full business analysis report (PDF)](reports/Superstore_Business_Analysis_Report.pdf)

## Reproducing the Analysis

1. Download or clone the repository.
2. In RStudio, set the working directory to the **repository root** (`Superstore-Business-Analysis`), not the `scripts` folder.
3. Open `scripts/Superstore Analysis.R`.
4. Run the script. It reads the CSV from `data/Sample - Superstore.csv` and uses `ggplot2` for charts.

## Limitations

This is a historical, observational analysis. Discounts and losses are associated in the data, but the analysis does not establish that discounts caused the losses. Product costs, customer demand, and other operational factors should be investigated before making policy changes.
