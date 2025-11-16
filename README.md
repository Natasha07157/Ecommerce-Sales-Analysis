# 📊 E-Commerce Sales Analysis (2011–2014) – End-to-End Data Analytics Project

![Dashboard](/Screenshot/Sales_ss.png)

# 📝 Project Overview
This **end-to-end data analytics project** analyzes four years of e-commerce sales data to uncover meaningful business insights such as **sales trends, customer behavior, product performance, and regional growth.**

The complete pipeline includes:
- Data extraction & cleaning using **MySQL**
- Exploratory analysis in **Excel**
- Interactive dashboards in **Power BI**
- Business KPIs such as Total Sales, Profit, AOV, Quantity Sold
- Advanced SQL queries to derive insights
- Power BI report with filters, slicers, charts, and custom measures

This project showcases the workflow of a Data Analyst handling raw data all the way to building dashboards for decision-making.

## 🎯 Objectives of the Project

✔ Identify top-performing states, cities, customers, categories

✔ Analyze year-wise and month-wise sales trends

✔ Calculate profit distribution across regions & categories

✔ Determine top revenue-generating products

✔ Calculate ROI %, AOV, and total KPIs

✔ Build a complete interactive dashboard for business users

## 🛠️ Tools & Technologies
| Tool / Tech  | Purpose                                                  |
| ------------ | -------------------------------------------------------- |
| **MySQL**    | Data cleaning, schema creation, loading CSV, KPI queries |
| **Excel**    | Quick EDA, validation                      |
| **Power BI** | Final dashboard, DAX measures, slicer interactions       |
| **GitHub**   | Project hosting & version control                        |

# 🗄️ 1. SQL Work (Data Cleaning, Loading & Analysis)
✔ **Database Schema:**

- The `schema.sql` file creates the sales database and defines all fields related to orders, customers, shipments, and products.

✔ **Data Loading:**

- The `load_data.sql` uses LOAD DATA INFILE to efficiently load the CSV file into MySQL.

✔ **Analysis Queries:**

- The `analysis_queries.sql` file includes:
- Top states by revenue
- Top customers
- Monthly sales trends
- Year-wise trends
- Category-wise profit analysis
- ROI by category
- Distinct product counts
- Top products by profit

These SQL insights were used directly in the dashboards.

# 📊 2. Excel Work (Exploratory Data Analysis)

Key analysis done in Excel:
- Category contribution calculations
- Month-wise breakdown
- Data quality checks
- Initial charts for validation
- Exporting cleaned dataset

Excel helped validate SQL results before pushing data into Power BI.

# 📈 3. Power BI Dashboard

I built two professional dashboards using the cleaned data:

## 📍 Dashboard 1: E-commerce Performance Overview

![Dashboard](/Screenshot/Sales_ss.png)

**E-commerce Performance Overview** focuses on overall business performance, featuring *Total Sales, Total Profit, Average Order Value, and Total Quantity Sold as primary KPIs.* It includes visuals such as **Monthly Sales Trends, Yearly Sales & Profit comparison, and distribution charts for Top Cities, Top Customers, and Top Selling Products.** A Category Share Contribution donut chart further highlights which product categories drive revenue. Together, these dashboards deliver a complete picture of sales trends, customer behavior, and product performance, enabling fast and effective decision-making.

## 📍 Dashboard 2: Regional Insights (2011–2014)

![Dashboard](/Screenshot/Regional_ss.png)

**Regional Insights** provides a *geographic and regional breakdown using KPIs such as Total Sales, Total Profit, Average Order Value, and Profit Margin %.* It highlights how different states and regions contribute to overall revenue through visuals like a **state-wise sales map, a bar chart of quantity sold by region, a regional share donut chart, and a Top 5 States by Sales ranking.** Users can refine the insights using Region and Category slicers for deeper comparison across product lines and locations.

# 🧮 DAX Measures Used
- **Total Sales:**

      > Total Sales = SUM('Ecommerce Sales Analysis'[sales])

- **Total Profit:**

      > Total Profit = SUM('Ecommerce Sales Analysis'[profit])

- **Average Order Value:**

      > AOV = [Total Sales] / DISTINCTCOUNT('Ecommerce Sales Analysis'[order_id])

- **Total Quantity Sold:**

      > Total Qty = SUM('Ecommerce Sales Analysis'[quantity])

- **Profit Margin %:**

      > Profit Margin % = DIVIDE([Total Profit], [Total Sales], 0)


# 📌 Business Insights Obtained
🔹 **Sales Trend:**
- Highest sales happened in **2014**, showing consistent growth.
- Seasonal peaks observed in **November and December.**

🔹 **Regional Performance:**
- *West region* generated the highest revenue.
- *South region* contributed the least.

🔹 **Category Insights:**
- *Technology* had the highest profitability.
- *Office Supplies* generated high volume but lower profit.

🔹 **Customer Insights:**
- A few key customers contributed significantly more revenue.

🔹 **Product Insights:**
- **Canon and Fellowes** products were among the top revenue generators.

# Conclusion

This **E-commerce Sales Analysis** provides meaningful insights into overall *sales performance, customer behavior, and product demand across different categories and regions.* By examining key metrics such as revenue, order volume, **top-selling products, and seasonal trends, the analysis helps identify growth opportunities and areas needing improvement.** These insights enable data-driven decision-making to optimize marketing strategies, improve inventory planning, and enhance overall business performance.

