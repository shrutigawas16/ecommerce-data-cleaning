# Brazilian E-Commerce Data Analysis

## Project Overview

This project explores the Brazilian E-Commerce Public Dataset by Olist to demonstrate a practical data processing and analysis workflow.

The project covers data exploration, data cleaning, data validation, business analysis using Python and SQL-based analysis using SQLite.

The objective is to transform raw e-commerce data into structured, analysis-ready datasets and extract meaningful business insights.

## Dataset

**Source:** [Brazilian E-Commerce Public Dataset by Olist – Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains information about customer orders, payments, products, sellers, reviews and delivery details.

The following datasets were used:

- Customers
- Orders
- Order Items
- Payments
- Products
- Sellers
- Reviews
- Product Category Translation

Raw data is not included in this repository. Download the dataset from Kaggle and extract the CSV files into `data/raw/` before running the notebooks.

## Technology Stack

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SQL
- SQLite
- Jupyter Notebook
- Git and GitHub

## Project Workflow

### 1. Data Exploration

- Loaded and inspected the source datasets.
- Analysed dataset dimensions, columns and data types.
- Identified missing values and duplicate records.
- Examined relationships between datasets.
- Generated a data profiling report.

### 2. Data Cleaning

- Handled missing values based on their business meaning.
- Identified and removed exact duplicate records.
- Converted timestamp columns into appropriate datetime types.
- Validated numerical values and business rules.
- Examined referential integrity across related datasets.
- Exported cleaned datasets and a cleaning summary.

### 3. Business Analysis Using Pandas

Analysed the cleaned data to answer business questions, including:

- Total product revenue and freight value.
- Order status distribution.
- Monthly revenue trends.
- Top-performing product categories.
- Highest-spending customers.
- Top sellers by revenue.
- Repeat customer percentage.
- Customer review distribution.

### 4. SQL Analysis Using SQLite

Loaded the cleaned datasets into SQLite and performed analytical queries using:

- SELECT, WHERE and GROUP BY
- Aggregate functions
- INNER JOIN and LEFT JOIN
- HAVING and ORDER BY
- Common Table Expressions (CTEs)
- Window functions such as RANK()
- Revenue and customer analysis

The SQL queries are available in `sql/business_analysis_queries.sql`.

### 5. Data Validation

Compared revenue calculated using Pandas with revenue calculated using SQL to verify consistency between the two approaches.

## Repository Structure

```text
ecommerce-data-cleaning/
│
├── notebooks/
│   ├── ecommerce_analysis.ipynb
│   ├── data_cleaning.ipynb
│   ├── business_analysis.ipynb
│   └── sql_analysis.ipynb
│
├── sql/
│   └── business_analysis_queries.sql
│
├── outputs/
│   └── analysis_results/
│
├── scripts/
│
├── requirements.txt
├── .gitignore
└── README.md
```

## Key Findings

Update this section with the actual results from the analysis.

| Business Metric | Result |
|---|---|
| Total Orders | [Insert result] |
| Unique Customers | [Insert result] |
| Total Product Revenue | [Insert result] |
| Average Order Value | [Insert result] |
| Repeat Customer Percentage | [Insert result] |
| Highest Revenue Category | [Insert category] |
| Highest Revenue Month | [Insert month] |

### Business Insights

1. [Describe an insight from the monthly revenue analysis.]
2. [Describe an insight from the product category analysis.]
3. [Describe an insight from customer behaviour or reviews.]

## How to Run the Project

### Prerequisites

- Python 3.10 or later
- Git
- Jupyter Notebook or Visual Studio Code

### Installation

Clone the repository:

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd ecommerce-data-cleaning
```

Create a virtual environment:

```bash
python -m venv venv
```

Activate it:

**Linux / macOS:**

```bash
source venv/bin/activate
```

**Windows:**

```bash
venv\Scripts\activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Download the Olist dataset from Kaggle and extract its CSV files into `data/raw/`.

Run the notebooks in this order:

1. `ecommerce_analysis.ipynb`
2. `data_cleaning.ipynb`
3. `business_analysis.ipynb`
4. `sql_analysis.ipynb`

## Project Scope and Future Improvements

This project currently focuses on batch data processing and analytical querying.

Potential extensions include:

- Building a reusable Python ETL pipeline.
- Automating data ingestion and cleaning.
- Implementing incremental data loads.
- Moving the SQLite workflow to PostgreSQL.
- Building an Apache Spark pipeline for distributed processing.
- Orchestrating workflows using Apache Airflow.
- Creating an interactive business dashboard.

## Author

Shruti Gawas

Data Engineering | Python | SQL | Data Analytics
