# Global Child Illiteracy & Learning Poverty Dashboard

## Project Overview

This project presents an end-to-end data analytics workflow focused on global education outcomes. Using **SQL Server** and **Power BI**, the analysis explores **learning poverty**, **out-of-school rates**, **foundational reading and numeracy proficiency**, and **regional disparities in child illiteracy** from **2010–2023**.

The objective is to transform raw education data into actionable insights that can support policymakers, development organizations, and education stakeholders.

---

## Business Problem

Despite global investments in education, millions of children remain unable to read and understand simple text by age 10, while many are still out of school. Regional disparities in education access and learning outcomes make it difficult for governments and organizations to identify where interventions are most urgently needed.

This dashboard was built to answer questions such as:

* Which regions have the highest learning poverty?
* Which regions have the highest out-of-school rates?
* How have education outcomes changed over time?
* Are reading and numeracy outcomes improving equally across regions?
* Which regions should be prioritized for educational intervention?

---

## Dataset Description

The dataset contains **112 regional observations** across multiple years and includes the following indicators:

* Region
* Year
* Learning Poverty (%)
* Out-of-School Rate (%)
* Foundational Reading Proficiency (%)
* Foundational Numeracy Proficiency (%)
* Average Years of Schooling
* Estimated Illiterate Children (Millions)

---

## Tools & Technologies

* **SQL Server Management Studio (SSMS)**
* **Microsoft SQL Server**
* **Power BI Desktop**
* **DAX (Data Analysis Expressions)**
* **CSV / Flat File Import**

---

## Data Cleaning Process

The raw dataset was imported into SQL Server and cleaned using SQL queries.

### Cleaning steps performed

1. Imported CSV using **Import Flat File**.
2. Verified row and column counts.
3. Checked for missing (`NULL`) values.
4. Checked for duplicate records.
5. Validated percentage fields (0–100 range).
6. Checked for invalid negative values.
7. Standardized data types.
8. Created a clean analytical view for reporting.

---

## SQL Analysis Performed

The following SQL techniques were used:

* `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`
* `COUNT()`, `AVG()`, `SUM()`, `MIN()`, `MAX()`
* `ROUND()` for two-decimal precision
* `CASE WHEN` for risk categorization
* Window functions (`RANK()`)
* `CREATE VIEW` for reusable Power BI modeling

### Example analytical questions

* Which region has the highest average learning poverty?
* Which region has the highest average out-of-school rate?
* How have education indicators changed from 2010–2023?
* Which regions have the strongest reading and numeracy outcomes?

---

## Power BI Dashboard

An interactive executive-style dashboard was developed in Power BI.

### KPI Cards

* **Average Learning Poverty (%)**
* **Average Out-of-School Rate (%)**
* **Estimated Illiterate Children (Millions)**
* **Average Years of Schooling**
* **Average Reading Proficiency (%)**
* **Average Numeracy Proficiency (%)**

### Visuals Included

* **Learning Poverty Trend** (Line Chart)
* **Out-of-School Trend** (Line Chart)
* **Learning Poverty by Region** (Bar Chart)
* **Out-of-School by Region** (Bar Chart)
* **Reading vs. Numeracy by Region** (Clustered Bar Chart)
* **Interactive Year and Region Slicers**

---

## Key Insights

* Average Global learning poverty is 36%

* Sub-saharan Africa records the highest learning poverty of 84% and the
highest out_of_school rate 17%

*Learning poverty shows a gradual decline over the study period, indicating modest
improvement in foundational education outcomes.

*Region with higher learning poverty, also tend to have higher out_of_school rates,
highlighting a strong education risk relationship.

* in the year 2019_2020 all region experience high rates of out_of_school_rates as
 this mark the year of global pendamic

*thier is need for continues global education intervention across all sub-saharan african region
to increase child school enrollment.


---

## Dashboard Features

* Interactive filtering by **Year** and **Region**
* Percentage metrics formatted with **two decimal places**
* Executive-friendly KPI layout
* Consistent color theme and visual hierarchy
* Trend analysis and regional benchmarking

---

## Skills Demonstrated

This project demonstrates proficiency in:

* Data Cleaning
* SQL Querying
* Data Validation
* DAX Measure Creation
* KPI Design
* Data Visualization
* Trend Analysis
* Regional Comparative Analysis
* Business Storytelling
* Dashboard Development

---

## Suggested Repository Structure

```text
Global-Child-Illiteracy-Dashboard/
│
├── README.md
├── SQL/
│   └── data_cleaning_and_analysis.sql
├── PowerBI/
│   └── Global_Child_Illiteracy_Dashboard.pbix
├── Dataset/
│   └── child_illiteracy_regional_trends.csv
└── Images/
    └── dashboard_screenshot.png
```

---

## Business Value

This project demonstrates how data analytics can support **evidence-based decision-making in education**. The dashboard enables stakeholders to:

* Identify high-risk regions
* Monitor progress over time
* Compare learning outcomes across regions
* Prioritize educational interventions
* Communicate findings through interactive visuals

---

## Author

**Sani Saidu**

B.Tech Biochemistry | Data Analyst | SQL & Power BI Enthusiast

This project was developed as part of a personal data analytics portfolio to demonstrate end-to-end skills in **SQL, Power BI, DAX, and business intelligence storytelling**.
