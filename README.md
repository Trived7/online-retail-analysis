# $\color{red}{\textbf{Online Retail Sales Analysis}}$

A sales analysis project built on a real-world e-commerce dataset containing over 500k transactions from a UK-based online retailer.

## Tools
- **Python / Pandas** — data cleaning and exploratory analysis
- **PostgreSQL / DBeaver** — SQL querying and aggregations
- **Matplotlib** — data visualizations
- **Power BI** — interactive dashboard

## Dataset
Online Retail Dataset sourced from [Kaggle](https://www.kaggle.com/datasets/lakshmi25npathi/online-retail-dataset).
Raw data: 525,461 rows. After cleaning: 407,664 rows.

Note: The raw and cleaned data files are not included in this repo due to file size. Download the raw dataset from the Kaggle link above.

## What I Did
- Cleaned raw data — removed nulls, negative quantities, bad prices, and renamed columns
- Imported cleaned data into PostgreSQL and ran business-focused queries
- Visualized trends in Python using Matplotlib
- Built an interactive Power BI dashboard with slicers and KPI cards

## Files
- `clean_retail.py` — data cleaning script
- `online_retail_analysis.ipynb` — exploratory analysis and visualizations
- `online_retail_SQL_Script.sql` — SQL queries for business analysis
- `Online_Retail_Dashboard.pbix` — Power BI dashboard

## Findings
- Total revenue across the dataset: £8.83 million
- The UK accounts for roughly 84% of all revenue
- Revenue spikes sharply in Q4, driven by holiday season demand
- A small group of customers drives a disproportionate share of revenue
- The top selling product by volume is the WHITE HANGING HEART T-LIGHT HOLDER
