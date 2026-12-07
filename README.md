# 📊 Retail Sales Analysis Project (Excel, SQL & Power BI)

## 📌 Project Overview
This end-to-end Data Analytics project explores and analyzes retail sales transactions across major Indian cities. The objective is to clean raw sales data, extract key performance indicators (KPIs) using **SQL**, and visualize actionable business insights through an interactive **Power BI** dashboard.

---

## 🛠️ Tech Stack & Tools Used
* **Microsoft Excel:** Initial data inspection, formatting, and dataset preparation (`retail_sales_dataset.xlsx`).
* **SQL (MySQL):** Database schema design, data standardization/cleaning, and business KPI querying (`SQL/sales_queries.sql`).
* **Power BI:** Interactive executive dashboard creation for visual storytelling (`Retail_Sales_Dashboard.pbix`).

---

## 📂 Repository Structure
```text
├── SQL/
│   └── sales_queries.sql           # SQL script for table creation, data cleaning & KPI analysis
├── retail_sales_dataset.xlsx       # Retail sales dataset (150 records across 5 cities)
├── Retail_Sales_Dashboard.pbix     # Interactive Power BI report file
├── sales_dashboard.png             # Preview image of the Power BI dashboard
└── README.md                       # Project documentation
```

---

## 🧹 Data Cleaning & SQL Analysis Highlights
1. **Data Standardization:** Normalized inconsistent text casing in `City` and standardized `Payment_Mode` entries (e.g., unifying `'upi'` to `'UPI'`).
2. **Core KPIs Extracted:** Calculated **Total Revenue**, **Total Orders**, **Total Units Sold**, and **Average Order Value (AOV)**.
3. **Category & Regional Insights:** Ranked product categories (*Electronics, Clothing, Home & Kitchen, Books*) and evaluated city-wise sales performance (*Delhi, Mumbai, Bangalore, Pune, Hyderabad*).
4. **Payment Preferences:** Analyzed transaction volumes across *UPI, Credit Card, Debit Card,* and *Cash on Delivery*.

---

## 📈 Dashboard Preview

![Retail Sales Dashboard](Screenshot%202026-12-07%20002909.png)
---

## 🚀 How to Use This Project
1. **Explore the Data:** Open `retail_sales_dataset.xlsx` to review the raw transactional structure.
2. **Run SQL Queries:** Execute `SQL/sales_queries.sql` in MySQL Workbench (or any SQL client) after importing the dataset to reproduce the cleaning steps and KPI summaries.
3. **View Interactive Visuals:** Open `Retail_Sales_Dashboard.pbix` in Power BI Desktop to filter metrics dynamically by city, category, and payment mode.
