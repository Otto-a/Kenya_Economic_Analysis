# Kenya Economic Analysis (1960–2025)

## Project Overview
This project analyses Kenya's economic performance between 1960 and 2025 using World Bank data.

It examines five economic indicators:
- Foreign Direct Investment (FDI)
- GDP Growth
- GDP Per Capita
- Inflation
- Unemployment
## Project Report

[View the Full Kenya Economic Analysis Report (PDF)](reports/Kenya_Economic_Analysis_Report.pdf)

## Objectives
- Explore long-term economic trends.
- Identify significant changes in economic indicators.
- Compare economic performance across periods.
- Examine relationships between economic indicators.
- Practise Python, SQL and data visualisation skills.

## Methodology
The project followed these steps:
1. **Data Collection:** Retrieved Kenya's economic indicators from the World Bank.
2. **Data Preparation:** Combined the individual datasets into one table using the Year column.
3. **Data Cleaning:** Checked data types, missing values and duplicate records. Missing values were retained rather than replaced with zero.
4. **Exploratory Data Analysis:** Used Python, Pandas and Matplotlib to examine trends, distributions and correlations.
5. **SQL Analysis:** Used MySQL to explore economic trends, calculate averages and compare different periods.
6. **Visualization:** Created charts to communicate the main findings.

## Tools Used
- Python
- Pandas and NumPy
- Matplotlib and Seaborn
- Jupyter Notebook
- MySQL

## Project Structure
```text
Kenya_Economic_Analysis/
│
├── data/
│   ├── Original World Bank csv files
│   └── kenya_economic_data.csv
│
├── images/
│   ├── gdp_growth.png
│   ├── inflation_trend.png
│   ├── Gdp_per_capita_trend.png
│   ├── correlation_heatmap.png
│   └── sql_analysis.png
│
├── notebooks/
│   ├── data_understanding.ipynb
│   └── exploratory_data_analysis.ipynb
│
├── sql/
│   └── kenya_economic_analysis.sql
│
└── README.md
```

## Key Findings
- Average GDP growth was 4.63%.
- Inflation peaked at 45.98% in 1993.
- FDI peaked at 3.09% of GDP in 2011.
- GDP per capita reached $2,362.86 in 2025.
- GDP per capita and unemployment had a positive correlation of 0.79.

## Data Source
[World Bank Open Data](https://data.worldbank.org/country/kenya)

## Limitations
- Some indicators have missing observations.
- Unemployment data begins in 1991.
- GDP per capita is measured in current US dollars.
- Correlation does not establish causation.

## Visualizations

### 1. GDP Growth Over Time
![GDP Growth Over Time](images/gdp_growth.png)

### 2. Inflation Over Time
![Inflation Over Time](images/inflation_trend.png)

### 3. GDP Per Capita Over Time
![GDP Per Capita Over Time](images/GDP_per_capita_trend.png)

### 4. Correlation Heatmap
![Correlation Heatmap](images/correlation_heatmap.png)

### 5. SQL Analysis
![SQL Analysis](images/sql_analysis.png)
