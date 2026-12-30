# Zomato Restaurant Analytics | End-to-End Data Analytics Project

An end-to-end restaurant analytics project that explores restaurant distribution, opening trends, ratings, pricing, cuisine popularity, table booking and online delivery using Excel, MySQL, Python, Power BI and Tableau.

## Tools & Technologies

![Excel](https://img.shields.io/badge/Excel-217346?style=flat-square&logo=microsoft-excel&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=flat-square&logo=powerbi&logoColor=black)
![Tableau](https://img.shields.io/badge/Tableau-E97627?style=flat-square&logo=tableau&logoColor=white)

## Project Overview

The objective is to transform restaurant-level data into actionable business insights by applying data preparation, relational modeling, SQL analysis and interactive dashboard development across multiple analytics platforms.

## Dataset Overview

| Metric | Value |
|---|---:|
| Restaurant records | 9,551 |
| Countries | 15 |
| Distinct city names | 141 |
| Distinct non-empty cuisine combinations | 1,825 |
| Restaurants offering table booking | 1,158 |
| Restaurants offering online delivery | 2,451 |

The workbook contains a restaurant-level Data sheet, a Country lookup sheet and a Raw Work sheet. The restaurant table includes identifiers, city and country details, cuisine combinations, ratings, cost, service availability and opening dates.

## Business Questions

1. Build a country mapping table.
2. Create calendar attributes from restaurant opening dates, including financial months and quarters.
3. Analyze the number of restaurants by country and city.
4. Evaluate restaurant openings by year, quarter and month.
5. Analyze restaurant counts by rating and rating category.
6. Segment restaurants using price buckets.
7. Calculate the percentage of restaurants offering table booking.
8. Calculate the percentage offering online delivery.
9. Analyze cuisine popularity, city-level restaurant counts and city-level average ratings.

## Project Workflow

1. **Excel:** Data preparation, lookup tables, PivotTables, analysis and a macro-enabled dashboard.
2. **Python:** Import restaurant and country data from Excel into MySQL using Pandas and SQLAlchemy.
3. **MySQL:** Analyze the data using joins, aggregation, CASE expressions, calendar attributes and percentage calculations.
4. **Power BI:** Interactive report covering the business questions, with Home, Dashboard, Cuisine Analysis, City Analysis and Thank You pages.
5. **Tableau:** A packaged restaurant dashboard featuring KPIs, country map, opening trends, rating and price buckets, top cities, top cuisines and service-availability percentages.

## Key Insights

- India accounts for 8,652 of 9,551 records (approximately 90.6%), so overall patterns are heavily influenced by India.
- New Delhi has the largest number of records (5,473), followed by Gurgaon (1,118) and Noida (1,080).
- Approximately 25.7% of restaurants offer online delivery.
- Approximately 12.1% of restaurants offer table booking.
- North Indian is the most frequent exact cuisine entry, appearing in 936 records.

These figures describe the provided dataset, not Zomato's current global operations.

## Repository Structure

```text
Zomato-Analytics-Project/
├── Dataset/
│   └── Zomato_Dataset.xlsx
├── Excel/
│   └── Zomato_Analysis.xlsm
├── SQL/
│   └── Zomato_Analysis.sql
├── Python/
│   ├── data_import.py
│   └── requirements.txt
├── Power-BI/
│   └── Zomato_Analysis.pbix
├── Tableau/
│   └── Zomato_Analytics.twbx
├── .gitignore
└── README.md
```

## How to Explore the Project

| Platform | File | How to open |
|---|---|---|
| Excel | [Excel Dashboard](Excel/Zomato_Analysis.xlsm) | Open in desktop Excel. Only enable macros if you trust the workbook. |
| Power BI | [Power BI Report](Power-BI/Zomato_Analysis.pbix) | Open in Power BI Desktop. Update source paths if needed to refresh. |
| Tableau | [Tableau Dashboard](Tableau/Zomato_Analytics.twbx) | Open in Tableau Desktop or a compatible Tableau application. |
| MySQL | [SQL Analysis](SQL/Zomato_Analysis.sql) | Run after importing the source data. |
| Python | [Import Script](Python/data_import.py) | Run the setup below. |

## MySQL Setup

Install Python, a running MySQL server and MySQL Workbench (or another SQL client).

From the repository root:

```bash
python -m pip install -r Python/requirements.txt
python Python/data_import.py
```

The script uses a relative dataset path, connects to MySQL on localhost with the root account, prompts for the password without storing it, and creates the `zomato` database and its `data` and `country` tables.

The import is intended for a fresh database and stops if a target table already exists. After importing, open and execute the SQL analysis file in MySQL Workbench. Run calendar creation once per fresh database.

## Analysis Notes

- Cuisine counts represent exact cuisine combinations rather than individually separated cuisines.
- Price-bucket queries use the supplied local-currency costs. Cross-country price comparisons need currency normalization.
- Opening dates and ratings are analyzed as supplied in the dataset; their original collection methodology is not independently verified.
- The dashboard files may contain original data-source paths. To refresh them on another computer, reconnect to the included dataset where needed.

## Skills Demonstrated

Data Cleaning · Data Transformation · Data Modeling · Excel PivotTables · VBA-enabled Reporting · SQL Joins · SQL Aggregation · Python ETL · Power BI · Tableau · Data Visualization · Business Intelligence

## Project Attribution

Academic / portfolio analytics project using the supplied Zomato restaurant dataset. Zomato is referenced for analytical purposes; this is not an official Zomato product. Confirm any applicable dataset and asset sharing permissions before public redistribution.
