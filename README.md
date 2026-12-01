# Retail Sales & Business Analytics

An end-to-end retail analytics project focused on analyzing sales performance, profitability, customer behavior, product trends, regional performance, and discount effectiveness using Python, SQL, and Power BI.

## 1. Project Overview

Retail businesses generate large volumes of transactional data. However, raw sales data alone does not provide a clear understanding of business performance.

This project transforms retail transaction data into meaningful business insights through data quality assessment, dimensional data modeling, SQL analysis, and interactive Power BI dashboards.

The primary objective is to understand what drives revenue and profitability, identify business performance patterns, and support data-driven decision-making.

## 2. Business Objectives

The project aims to answer key business questions:

- How is the business performing in terms of overall sales and profit?
- Which product categories and sub-categories contribute most to revenue and profitability?
- Which customers and customer segments generate the highest sales?
- Which regions and states demonstrate stronger business performance?
- How do sales and profits change over time?
- How do discounts influence sales revenue, order quantities, and profitability?
- Are higher discounts actually beneficial to the business?
- Which areas present opportunities for improving business performance?

## 3. Dataset

**Dataset:** Sample Superstore

The project uses the Sample Superstore retail dataset, containing 9,994 records and 21 columns.

The dataset includes information about:

- Orders and order dates
- Customers and customer segments
- Products, categories, and sub-categories
- Geographic details such as region, state, and city
- Sales, quantity, discount, and profit

This transaction-level dataset provides the foundation for analyzing retail business performance.

## 4. Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data exploration and quality assessment |
| Pandas | Data manipulation and analysis |
| PostgreSQL | SQL-based business analysis |
| Power BI | Interactive dashboards and visualization |
| DAX | Measures and business KPIs |
| Power Query | Data transformation |
| GitHub | Version control and project documentation |

## 5. Project Workflow

### Phase 1: Data Understanding & Quality Assessment

Python and Pandas were used to understand the dataset and assess its quality.

Activities included:

- Exploring dataset structure and data types.
- Checking missing values and duplicate records.
- Understanding numerical and categorical variables.
- Identifying potential data quality issues.
- Preparing data for further analysis.

### Phase 2: Data Modeling

The data was organized using a dimensional modeling approach.

The model follows a Star Schema structure, consisting of:

**Fact Table**
- FactSales

**Dimension Tables**
- DimProduct
- DimCustomer
- DimDate
- DimGeography

This structure separates transactional measures from descriptive attributes and supports efficient analytical reporting.

### Phase 3: SQL Business Analysis

PostgreSQL was used to perform business-focused analysis and answer analytical questions.

Key analytical areas included:

- Overall sales and profit analysis.
- Monthly and yearly sales trends.
- Product category and sub-category performance.
- Customer and segment performance.
- Regional and geographic analysis.
- Discount impact on sales and profitability.
- Identification of top-performing products and customers.

### Phase 4: Power BI Dashboard Development

Power BI was used to build interactive dashboards that present important business metrics and analytical findings.

The reporting focuses on:

- Overall business performance.
- Sales and profitability trends.
- Product performance.
- Customer and segment analysis.
- Regional performance.
- Interactive filtering and drill-down analysis.

## 6. Discount Impact Analysis

Discount analysis is an important part of this project because increasing sales revenue does not necessarily mean increasing profitability.

The analysis investigates two major relationships:

**A. Discount vs Sales Performance**

- How do different discount levels relate to sales revenue?
- Do higher discounts correspond with increased order quantities?
- Which discount levels are associated with stronger sales performance?

**B. Discount vs Profitability**

- How do discounts affect profit and profit margins?
- Are heavily discounted transactions more likely to generate lower profits or losses?
- Are there discount ranges where sales performance improves without significantly compromising profitability?

**Business Perspective:**

The objective is to understand whether discount-driven sales growth translates into sustainable business performance and to identify opportunities for more effective discount strategies.

## 7. Key Business Questions

The project explores the following questions:

1. What is the overall sales and profit performance of the business?
2. Which product categories contribute the most to total sales?
3. Which sub-categories generate the highest and lowest profits?
4. Which customer segments contribute most to revenue?
5. Which regions and states demonstrate stronger performance?
6. What are the monthly and yearly sales trends?
7. How do different discount levels influence sales revenue and order quantities?
8. Do higher discounts negatively affect profit margins?
9. Are there discount ranges where sales increase without significantly compromising profitability?
10. What business opportunities can be identified from the overall analysis?

## 8. Expected Business Value

The analysis is intended to help business stakeholders:

- Monitor overall sales and profitability.
- Identify high-performing and underperforming products.
- Understand customer and regional contributions.
- Evaluate discount effectiveness.
- Make more informed pricing and promotional decisions.
- Identify opportunities to improve revenue and profitability.

## 9. Repository Structure

```text
Retail-Sales-Business-Analytics/
│
├── Data/
│   ├── FactSales.csv
│   ├── DimProduct.csv
│   ├── DimCustomer.csv
│   ├── DimDate.csv
│   └── DimGeography.csv
│
├── Python/
│   └── 01_Retail_data_quality_assessment.ipynb
│
├── SQL/
│   └── retail_analysis_queries.sql
│
├── PowerBI/
│   └── Retail_Analytics.pbix
│
├── Screenshots/
│
└── README.md
```

## 10. Project Status

The initial version of the project has been published on GitHub.

Further improvements, dashboard refinements, documentation, and additional analytical insights will be incorporated as the project evolves.

## 11. Author

**Shweta**

GitHub: [Shwet-aa](https://github.com/Shwet-aa)

Repository: [Retail Sales & Business Analytics](https://github.com/Shwet-aa/Retail-Sales-Business-Analytics)
