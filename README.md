
## Dashboard Previews

### 1. Executive Sales Overview

![Executive Sales Overview](outputs/screenshots/dashboard_1_executive_sales.png)

### 2. Customer Intelligence Dashboard

![Customer Intelligence](outputs/screenshots/dashboard_2_customer_intelligence.png)

### 3. Product & Sales Analysis

![Product and Sales Analysis](outputs/screenshots/dashboard_3_product_sales.png)




# E-Commerce Customer Intelligence & Sales Analytics

An end-to-end data analytics project that transforms raw e-commerce transaction data into actionable business insights using Python, SQL, and Tableau.

## Project Overview

This project analyzes e-commerce sales and customer purchasing behavior to identify revenue trends, high-value customers, customer segments, and top-performing products.

The project combines:

- Python for data cleaning, EDA, and RFM analysis
- SQL for business analysis and data transformation
- Tableau for interactive business dashboards
- RFM segmentation for customer intelligence

## Dataset

The dataset contains e-commerce transaction records with information such as:

- Invoice
- Product / Stock Code
- Product Description
- Quantity
- Invoice Date
- Price
- Customer ID
- Country

### Dataset Summary

| Metric | Value |
|---|---:|
| Total cleaned records | 417,503 |
| Purchase transactions | 407,664 |
| Return transactions | 9,839 |
| Unique customers | 4,381 |
| RFM customers | 4,312 |
| Unique products | 4,031 |
| Countries | 37 |
| Dataset period | Dec 2009 – Dec 2010 |

> December 2010 contains data only through December 9 and is therefore treated as a partial month.

## Project Workflow

```text
Raw E-Commerce Data
        ↓
Data Cleaning & Validation
        ↓
Exploratory Data Analysis
        ↓
RFM Customer Segmentation
        ↓
SQL Business Analysis
        ↓
Tableau Data Preparation
        ↓
Interactive Dashboards
        ↓
Business Insights


Technologies Used

* Python
* Pandas
* NumPy
* Matplotlib
* Seaborn
* Jupyter Notebook
* SQLite
* SQL
* DBeaver
* Tableau

Data Processing

The data cleaning process included:

* Handling missing customer IDs
* Removing duplicate records
* Identifying cancelled transactions
* Separating purchases and returns
* Creating revenue metrics
* Converting and extracting date information
* Creating analytical datasets for SQL and Tableau


Revenue was calculated as:
    Revenue = Quantity × Price


RFM Customer Segmentation

RFM analysis was performed using:

* Recency: How recently a customer purchased
* Frequency: Number of unique invoices
* Monetary: Total customer revenue

Customers were segmented into:

* Champions
* Loyal Customers
* Potential Loyalists
* At Risk
* Need Attention
* Lost Customers

Key RFM Findings

* 4,312 customers were included in the RFM analysis.
* Champions consisted of 911 customers.
* Champions contributed approximately 64.1% of customer revenue.
* 521 customers were classified as At Risk.
* 1,025 customers were classified as Lost Customers.

SQL Analysis

SQL was used to perform business analysis including:

* Overall revenue and order KPIs
* Monthly revenue analysis
* Product performance
* Country-level revenue
* Customer revenue analysis
* Top customer identification
* Monthly growth analysis
* Customer segment analysis

The SQLite database and SQL queries are available in the database/ and sql/ directories.


## Dataset Availability

The original raw dataset and large transaction-level processed datasets are not included in this repository due to file size.

The RFM customer-level dataset is included in `data/processed/`.

The notebooks document the complete data preparation, analysis, and RFM segmentation workflow used to generate the analytical datasets.
Tableau Dashboards

1. Executive Sales Overview

Provides a high-level view of:

* Revenue
* Orders
* Customers
* Average Order Value
* Monthly revenue trends
* Top products
* Country performance


2. Customer Intelligence

Provides customer-level analysis using RFM segmentation:

* Customer distribution
* Revenue by customer segment
* Customer value
* Top customers
* Recency
* Frequency
* Monetary value


3. Product & Sales Analysis

Provides product and sales performance analysis:

* Revenue
* Orders
* Quantity sold
* Average selling price
* Monthly revenue trend
* Top products
* Country revenue


Key Business Insights

Sales Performance

Revenue remained relatively stable through much of mid-2010 before increasing strongly from September through November.

November 2010 recorded the highest monthly revenue at approximately £1.17M.

Customer Intelligence

The analysis shows a strong concentration of revenue among high-value customers.

Champions represented approximately 21% of RFM customers but contributed approximately 64% of customer revenue.

Product Performance

A relatively small group of high-performing products contributes a substantial share of overall revenue, highlighting concentration in product-level sales performance.


Repository Structure

ecommerce intelligence/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── database/
│   ├── create_database.py
│   └── ecommerce.db
│
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_exploratory_data_analysis.ipynb
│   └── 04_rfm_customer_segmentation.ipynb
│
├── sql/
│   └── business_analysis.sql
│
├── tableau/
│   └── ecommerce_analytics.twb
│
├── outputs/
│   ├── charts/
│   ├── insights/
│   └── screenshots/
│
├── requirements.txt
├── .gitignore
└── README.md


Skills Demonstrated

Data Analytics:
Data Cleaning • EDA • KPI Analysis • Customer Segmentation • RFM Analysis

SQL:
Aggregations • Joins • Window Functions • CTEs • Date Analysis • Business Queries

Visualization:
Tableau • Dashboard Design • Interactive Filters • KPI Cards • Trend Analysis

Python:
Pandas • NumPy • Matplotlib • Seaborn • Jupyter

Conclusion

This project demonstrates an end-to-end analytics workflow, from raw transaction data through data preparation, customer segmentation, SQL analysis, visualization, and business insight generation.

### Step 2: Save it

Then run:

```bash
git status --short




