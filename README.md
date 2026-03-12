# Ecommerce Customer Conversion Funnel & Drop-off Analysis

This project analyzes the ecommerce customer journey using the **thelook_ecommerce** Google BigQuery Public Dataset. The goal of the analysis is to understand how users move through the purchase funnel and identify where the largest customer drop-offs occur.

The project builds SQL pipelines to transform raw behavioral and transactional data into structured funnel metrics, which are then visualized in **Power BI** to analyze conversion efficiency and long-term customer behavior trends.

---

## Tools Used 
- SQL (Google BigQuery)
- Power BI

---

## Analysis Performed

- Built SQL pipelines to combine behavioral event data with transactional order data.
- Constructed monthly funnel tracking metrics for **Product View -> Add to Cart -> Purchase** stages.
- Calculated key funnel conversion rates including:
   - View-to-Cart Conversion Rate
   - Cart-to-Purchase Conversion Rate
   - Overall View-to-Purchase Conversion Rate
- Analyzed monthly funnel volumes to track changes in user engagement over time.
- Evaluated long-term conversion trends to assess improvements in purchasing efficiency.

---

## Key Funnel Metrics

- **View -> Cart Conversion Rate:** 60.6%
- **Cart -> Purchase Conversion Rate:** 17.1%
- **Overall Purchase Conversion Rate:** 12.7%

---

## Key Insights

- The **largest funnel leakage occurs during the checkout stage**, where approximately **79.6% of carts do not convert into purchases**.
- A large portion of users successfully reach the cart stage, indicating strong product discovery and browsing engagement.
- Conversion efficiency shows **gradual improvement over time**, suggesting potential improvements in user exprience or purchasing behavior.
- Despite strong product engagement, checkout optimization remains a major opportunity to improve overall revenue conversion.

---

## Repository Contains
- `converison_funnel_queries.sql` -- SQL queries used to build funnel tracking metrics and conversion rate calculations.
- `Converison Funnel Dashboard.png` -- Power BI dashboard visualizing funnel performance, drop-off rates, and long-term conversion trends.

---

## Dataset

Source: Google BigQuery Public Dataset
Dataset Name: thelook_ecommerce













    
