# 🍔 Zomato Food Delivery Performance Analysis

## 📌 Project Overview

This project focuses on analyzing Zomato food delivery data using SQL and Tableau. The objective is to understand food delivery trends, evaluate delivery partner performance, and identify factors affecting delivery time.

The project includes SQL-based data exploration, data quality checks, business analysis, and an interactive Tableau dashboard to present meaningful insights.

## 🎯 Project Objectives

- Analyze overall food delivery performance.
- Identify order trends across different cities.
- Understand the impact of weather and traffic on delivery time.
- Analyze delivery partner performance and ratings.
- Explore food category and vehicle type distribution.
- Identify factors influencing delivery time.

## 🛠️ Tools & Technologies Used

- **SQL (MySQL):** Data exploration, data cleaning checks, and business analysis.
- **Tableau:** Interactive dashboard creation and data visualization.
- **Microsoft Excel / CSV:** Dataset storage and handling.

## 🗄️ SQL Analysis

The SQL file (`Zomato project.sql`) contains queries for database creation, data import, data exploration, data quality checks, and advanced business analysis.

### 1. Database Setup & Data Import
- Created database `Zomato_Project`.
- Created the `zomato_raw` table.
- Imported the Zomato dataset using `LOAD DATA LOCAL INFILE`.
- Checked imported records.

### 2. Data Exploration (EDA)
Performed SQL queries to analyze:
- Total number of orders.
- Unique delivery partners.
- Orders by city.
- Orders by vehicle type.
- Orders by weather conditions.
- Orders by road traffic density.
- Orders by food type.
- Festival vs non-festival orders.

### 3. Data Cleaning & Quality Checks
Performed data quality checks to identify:
- Missing values.
- Duplicate records.
- Invalid delivery partner ratings.
- Invalid delivery partner ages.

### 4. Advanced SQL Business Analysis

Performed advanced analysis using SQL aggregate functions, CASE statements, CTEs, date functions, and geographical distance calculations.

Key analysis includes:

- Average delivery time.
- Average delivery time by city.
- Weather impact on delivery time.
- Traffic impact on delivery time.
- Festival impact on delivery time.
- Vehicle condition vs delivery time.
- Delivery partner ratings analysis.
- Delivery time by vehicle type.
- Multiple deliveries impact.
- Food type vs delivery time.
- Delivery partner performance.
- Top 10 fastest delivery partners.
- Top 10 slowest delivery partners.
- Order time analysis (Morning, Afternoon, Evening, Night).
- Restaurant preparation time.
- Daily and monthly order trends.
- Delivery distance analysis using the Haversine formula.
- Distance vs delivery time.
- Delivery performance categories (Fast, Average, Slow).

## 📊 Tableau Dashboard

Created an interactive dashboard titled:

**Food Delivery Performance Dashboard**

### Key Performance Indicators (KPIs)

- 🛒 Total Orders: 45,584
- ⏱️ Average Delivery Time: 26.29 minutes
- ⭐ Average Delivery Rating: 4.634
- 🛵 Total Delivery Partners: 1,320

### Dashboard Visualizations

1. **Order Distribution by Vehicle Type** – Analyzes order distribution across different vehicle types.
2. **City-wise Order Distribution** – Displays orders across different city categories.
3. **Impact of Weather on Delivery Time** – Analyzes the relationship between weather conditions and average delivery time.
4. **Daily Order Volume Trend** – Shows daily order trends over time.
5. **Food Category-wise Order Distribution by City** – Compares food categories across city categories.

### Interactive Filters (Slicers)

- 📍 City / Area
- 📅 Order Date
- 👤 Delivery Partner ID

These filters allow users to explore the dashboard interactively.

## 💡 Key Business Insights

This project helps explore:

- Which city categories generate the highest number of orders.
- How weather conditions influence delivery time.
- How traffic density affects delivery performance.
- Which vehicle types are used for different orders.
- How delivery partner ratings relate to delivery performance.
- Which delivery partners have the fastest and slowest average delivery times.
- How order volume changes daily and monthly.
- How delivery distance influences delivery time.

## 📁 Project Files

```text
Zomato-Food-Delivery-Analysis/
│
├── README.md
│
├── Zomato project.sql
│
├── Zomato food delivery dashboard.twbx
│
└── images/
    └── dashboard-preview.png
```

## 🚀 How to Run This Project

### SQL Analysis

1. Install MySQL.
2. Open MySQL Workbench.
3. Create and select the database using the SQL script.
4. Update the CSV file path in the `LOAD DATA LOCAL INFILE` statement according to your system.
5. Import the dataset.
6. Execute the SQL queries to perform data exploration and business analysis.

**Note:** Queries referencing `zomato_clean` require that table to be created separately before execution. The provided script also uses a local CSV file path that must be updated.

### Tableau Dashboard

1. Download the Tableau packaged workbook (`.twbx`).
2. Open it using Tableau Desktop.
3. Navigate to the dashboard.
4. Use the interactive filters.
5. Explore the visualizations and KPIs.

## 🎯 Project Outcome

Developed an end-to-end food delivery analytics project using SQL and Tableau to explore order patterns, delivery performance, customer ratings, and operational factors affecting delivery time.

This project demonstrates practical skills in SQL querying, data exploration, data quality analysis, business analysis, and interactive data visualization.

## 👩‍💻 Author

**Sanika Ghadge**

Aspiring Data Analyst

