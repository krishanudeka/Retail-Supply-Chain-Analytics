# Project Summary: End-to-End Retail Sales Analytics Using SQL and Power BI



## 1. Project Title



**End-to-End Retail Sales Analytics Using SQL and Power BI**



## 2. Project Objective



The objective of this project was to build a complete business intelligence solution for retail sales analysis. The project started from a raw Global Superstore dataset and transformed it into a structured MySQL database, followed by SQL-based data validation, business analysis, Power BI reporting views, and an interactive dashboard.



The final deliverable is a three-page Power BI dashboard that helps business users analyze executive performance, product profitability, market performance, and customer behavior.



## 3. Business Context



Retail organizations need clear visibility into sales, profitability, customer activity, product performance, and market-level trends. Raw transactional data often contains duplicated records, inconsistent formats, and unstructured relationships, making it difficult to use directly for business reporting.



This project demonstrates how SQL and Power BI can be combined to create a reliable analytics workflow from raw data to business-ready dashboard insights.



## 4. Dataset



The project uses the Global Superstore dataset from Kaggle.



* Dataset: Global Superstore dataset

* Source: Kaggle

* Original format: Excel

* Prepared format: CSV for MySQL import



The raw dataset is not included in this repository due to licensing and file-size considerations. The dataset source is documented in `data/README.md`.



## 5. Tools Used



| Tool             | Purpose                                                             |

| ---------------- | ------------------------------------------------------------------- |

| MySQL Workbench  | Database creation, SQL development, EER diagram                     |

| MySQL            | Relational database storage and querying                            |

| Power BI Desktop | Dashboard creation and visualization                                |

| DAX              | KPI and business measure creation                                   |

| SQL              | Data quality checks, transformations, analysis, and reporting views |

| Excel / CSV      | Source data preparation                                             |

| GitHub           | Portfolio documentation and project sharing                         |



## 6. Database Workflow



The SQL workflow followed a structured end-to-end process:



1. Created a dedicated MySQL database.

2. Created a staging table for the raw imported dataset.

3. Imported the prepared CSV file into MySQL.

4. Performed data quality checks.

5. Created normalized relational tables.

6. Populated the normalized tables from the staging layer.

7. Validated relationship integrity.

8. Created SQL business analysis queries.

9. Created Power BI reporting views.



This workflow ensured that the dashboard was based on a clean, validated, and structured data model.



## 7. Relational Database Design



The original dataset was transformed into a normalized relational structure. The main tables included:



* `orders`

* `order_items`

* `customers`

* `products`

* `categories`

* `locations`

* `stg_global_superstore`



An EER diagram was created in MySQL Workbench to document the database design and relationships.



Key relationships included:



* Customers to orders

* Locations to orders

* Orders to order items

* Products to order items

* Categories to products



## 8. Data Quality and Validation



The project included several data validation steps:



* Row count checks

* Duplicate checks

* Missing value checks

* Date parsing checks

* Relationship integrity checks

* Orphan record checks

* Validation of normalized table row counts

* Validation of Power BI reporting views



All relationship integrity checks returned zero invalid records, confirming that the normalized model was consistent.



## 9. SQL Business Analysis



SQL was used to answer business questions such as:



* What are the total sales, total profit, profit margin, total orders, and total customers?

* How did sales and profit develop over time?

* Which categories and sub-categories perform best?

* Which products generate the highest sales and profit?

* Which products are loss-making?

* Which markets, regions, and countries contribute most to sales?

* Which customer segments generate the most revenue?



## 10. Power BI Data Model



Power BI was connected to the MySQL database using reporting views created in SQL.



The main Power BI views included:



* `vw_sales_fact`

* `vw_date_dim`

* `vw_product_performance`

* `vw_customer_performance`

* `vw_market_performance`

* `vw_monthly_sales`



A relationship was created between the date dimension and the sales fact view to support interactive time-based filtering.



## 11. DAX Measures



Several DAX measures were created for business reporting, including:



* Total Sales

* Total Profit

* Profit Margin %

* Total Orders

* Total Customers

* Average Order Value

* Average Discount

* Average Shipping Days

* Loss-Making Sales

* Loss-Making Orders

* Loss-Making Sales %



These measures were used across the dashboard pages to provide consistent KPI calculations.



## 12. Power BI Dashboard Pages



### Page 1: Executive Overview



This page provides a high-level summary of business performance.



Main elements:



* Total Sales

* Total Profit

* Profit Margin %

* Total Orders

* Total Customers

* Average Order Value

* Monthly Sales Trend

* Sales by Category

* Sales by Market

* Interactive slicers



### Page 2: Product Profitability



This page focuses on product and category profitability.



Main elements:



* Top 10 Products by Sales

* Top 10 Products by Profit

* Profit Margin by Sub-Category

* Lowest-Profit Products table

* Loss-Making Sales %

* Product, category, market, year, and sub-category slicers



### Page 3: Market & Customer Performance



This page focuses on geographic and customer performance.



Main elements:



* Sales by Market

* Profit Margin by Country

* Sales by Segment

* Top Customers by Sales

* Market, country, year, and segment slicers



## 13. Key Findings



The analysis identified several important business insights:



* Total sales were approximately 12.64M.

* Total profit was approximately 1.47M.

* Overall profit margin was approximately 11.61%.

* The dataset included approximately 25K orders and 5K customers.

* Technology was the strongest category by sales.

* High sales did not always mean high profitability.

* Several products generated negative profit and require further business review.

* APAC, EU, and US were among the strongest markets by sales.

* Customer performance varied significantly across segments.



## 14. Business Recommendations



Based on the analysis, the following recommendations were made:



1. Investigate loss-making products to understand whether discounting, shipping costs, or pricing strategy are reducing profitability.

2. Prioritize high-margin products and sub-categories in commercial planning.

3. Review discount strategies for products with high sales but weak profit.

4. Use market-level performance analysis to support regional sales strategy.

5. Monitor customer segments separately because customer behavior and profitability differ by segment.

6. Maintain SQL reporting views as a stable reporting layer for Power BI dashboards.



## 15. Skills Demonstrated



This project demonstrates the following skills:



* SQL database creation

* Data staging

* Data quality checking

* Data cleaning and transformation

* Relational database design

* EER diagram creation

* Relationship integrity validation

* SQL business analysis

* Power BI reporting view creation

* Power BI data modeling

* DAX measure creation

* Dashboard design

* Business intelligence reporting

* Analytical storytelling

* GitHub portfolio documentation



## 16. Final Outcome



The final result is a complete end-to-end SQL and Power BI analytics project that transforms a raw retail dataset into a structured relational database and an interactive dashboard. The project is suitable for a professional data analytics, BI, or junior data science portfolio.



