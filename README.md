# H&M Retail Data Analytics Using Python and SQL

## Project Overview

This project focuses on analysing H&M retail data using **Python and SQL** to understand customer purchasing behaviour, product performance, sales patterns, and pricing relationships.

The objective is to use data analytics techniques to identify meaningful patterns and generate insights that can support better retail business decisions.

## Business Problem

In the competitive fashion retail industry, understanding customer behaviour, product demand, and pricing patterns is important for business performance.

This project analyses H&M retail data to explore:
- Customer purchasing behaviour.
- Product and category performance.
- Sales patterns and trends.
- Relationships between customer, product, and transaction characteristics.
- Factors associated with product transaction prices.

## Project Objectives

1. Clean and prepare the H&M dataset for analysis.
2. Perform exploratory data analysis (EDA).
3. Identify customer and product-level patterns.
4. Use SQL queries to retrieve and analyse business information.
5. Create meaningful data visualisations.
6. Apply multiple linear regression with and without interaction effects.
7. Compare model performance and interpret the results.
8. Develop data-driven business recommendations.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data analysis and modelling |
| Pandas | Data manipulation |
| NumPy | Numerical calculations |
| Matplotlib | Data visualisation |
| Seaborn | Statistical visualisation |
| Statsmodels | Regression analysis |
| Scikit-learn | Model evaluation |
| SQL | Database queries and analysis |
| Google Colab | Notebook execution |
| GitHub | Project documentation and version control |

## Project Workflow

### 1. Data Preparation
- Dataset loading
- Data cleaning
- Handling missing values
- Duplicate checking
- Data type conversion

### 2. Exploratory Data Analysis
- Descriptive statistics
- Customer analysis
- Product category analysis
- Sales pattern analysis
- Correlation analysis
- Data visualisations

### 3. SQL Analysis
- Database creation
- Table creation
- Data retrieval
- Filtering and sorting
- Aggregate functions
- GROUP BY and HAVING
- Joins
- Business-focused SQL queries

### 4. Regression Analysis

Two multiple linear regression models are developed:

- **Model 1:** Multiple Linear Regression without interaction.
- **Model 2:** Multiple Linear Regression with an interaction between customer age and sales channel.

Model evaluation includes:
- R-squared
- Adjusted R-squared
- AIC and BIC
- F-statistic and p-value
- Root Mean Squared Error (RMSE)
- Mean Absolute Error (MAE)
- Residual analysis

The dependent variable in the current regression analysis is transaction price.

### 5. Business Recommendations

The findings are used to develop recommendations related to:
- Customer purchasing patterns
- Product and category performance
- Pricing relationships
- Retail business decision-making

## Repository Structure

```text
H-M-Retail-Data-Analytics/
│
├── Dataset/
│   └── HM_Dataset_Cleaned.xlsx
│
├── Python/
│   ├── H&M_Analysis.ipynb
│   └── HM_Complete_Regression_Analysis.ipynb
│
├── SQL/
│   └── H&M_Sales_Analysis.sql
│
├── Outputs/
│   ├── Regression_Results.xlsx
│   ├── SQL_Query_Results.csv
│   └── Visualisations/
│
├── Report/
│   └── Final_Project_Report.docx
│
└── README.md
```

*The folder structure is a suggested organisation. Add files as they are completed.*

## Key Deliverables

- Cleaned H&M dataset
- Python analysis notebook
- SQL scripts and query outputs
- Regression analysis and model comparison
- Data visualisations
- Excel results
- Final project report

## Dataset Source

**Dataset:** H&M Retail Dataset

**Source URL:** [Insert the original dataset source link here]

**Licence:** [Insert the dataset licence or usage terms here]

The dataset source and licence should be verified and acknowledged before final submission.

## Limitations

- The analysis is based on the available dataset and its variables.
- Observed relationships do not necessarily establish causation.
- Regression results depend on the selected variables and modelling assumptions.
- The current regression model analyses transaction price rather than directly forecasting sales revenue or sales volume.

- kaggle dataset linkm:- https://www.kaggle.com/datasets/bernaded/hnm-dataset
  

## Conclusion

This project demonstrates the application of Python and SQL in retail business analytics. By combining data cleaning, exploratory analysis, database queries, visualisation, and regression modelling, the project aims to convert retail data into useful business insights.

## Author

**Student Project – Data Analytics Using Python and SQL**

**Business Case:** H&M Retail Analytics

**Academic Project**
