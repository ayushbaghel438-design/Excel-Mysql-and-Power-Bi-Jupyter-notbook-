# data-analyst-first-project
# Customer Shopping Behavior Analysis

An end-to-end data analysis project on who buys, what sells, and how subscription and discounts relate to revenue.

![Excel](https://img.shields.io/badge/Excel-217346?style=flat&logo=microsoftexcel&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=flat&logo=microsoftsqlserver&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=flat&logo=powerbi&logoColor=black)

## Business Questions
1. Which gender, age group and category bring in the most revenue?
2. Do subscribers spend more per purchase?
3. Which products sell the most and are rated highest?
4. Which products are most often bought with a discount?

## Workflow
```mermaid
flowchart LR
    A[Raw data<br>Excel] --> B[Preparation<br>pandas]
    B --> C[SQL Server<br>SQLAlchemy]
    C --> D[SQL analysis]
    D --> E[Power BI<br>dashboard]
```

## Key Numbers

| Metric | Value |
|---|---|
| Customers | 3,900 |
| Total revenue | $233,081 |
| Average purchase | $59.76 |
| Average review rating | 3.75 |
| Subscribers | 27% |

## Key Insights
- Male customers generate **67.7%** of revenue.
- **Clothing** is the largest category (about 45% of revenue).
- Subscribers and non-subscribers spend about the same per purchase ($59.49 vs $59.87).
- **Young Adults** are the top age group by revenue ($62,143), though the age groups are close.

## Product Highlights

| Category | Top item | Orders |
|---|---|---|
| Accessories | Jewelry | 171 |
| Clothing | Blouse, Pants (tie) | 171 |
| Footwear | Sandals | 160 |
| Outerwear | Jacket | 163 |

- **Top rated:** Gloves (3.86), Sandals (3.84), Boots (3.82)
- **Most often discounted:** Hat (50%), Coat (49%), Sneakers (49%)

## Sample Query
```sql
SELECT subscription_status,
       COUNT(*) AS total_customers,
       AVG(CAST(purchase_amount AS FLOAT)) AS avg_spend,
       SUM(purchase_amount) AS total_revenue
FROM customers
GROUP BY subscription_status;
```

## Recommendations
- Test subscriber-only offers to raise spend per purchase.
- A/B test discounts on Hat, Coat and Sneakers.
- Keep Clothing and Accessories well stocked.

## Files
- [Full report (PDF)](Customer_Behavior_Analysis_Report.pdf)
- [Excel summary and charts](Customer_Behavior_Analysis.xlsx)

## Limitations
- The data has no cost information, so profit and loss are not calculated.
- The dashboard screenshot in the report shows doubled counts and totals because of duplicate rows. The figures above are the corrected ones.

## Author
**Ayush Baghel**
[GitHub](https://github.com/ayushbaghel438-design) | [LinkedIn](https://linkedin.com/in/ayush-baghel-91b64a396)
