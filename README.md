# India Mutual Fund & ETF Performance Analysis
### A complete end-to-end Data Analyst project using Python & PostgreSQL

## 📊 Project Overview

This portfolio project demonstrates a complete **data analysis pipeline** using Python. The objective was to clean, standardize, and prepare a raw dataset of Indian Mutual Funds and ETFs for reliable performance analysis and Exploratory Data Analysis (EDA). The final, processed dataset is structured and ready for seamless loading into a PostgreSQL database for further use.

The project showcases strong skills in **Data Wrangling, Data Transformation, and Exploratory Data Analysis** using the Python data science stack (Pandas, NumPy, Matplotlib, Seaborn).

## 🎯 Objectives

- **Data Preparation:** Clean and standardize the raw Mutual Fund & ETF dataset to ensure accuracy and reliability for analysis.
- **Handle Data Inconsistencies:** Correct inconsistent data formats (dates, numeric fields), handle missing values, and remove unnecessary columns.
- **Feature Engineering:** Generate important derived metrics required for in-depth performance analysis.
- **Exploratory Data Analysis (EDA):** Identify key trends, outliers, and patterns within the mutual fund landscape to derive actionable insights.
- **PostgreSQL Readiness:** Structure the final dataset for efficient loading into a relational database.

## Goal of the Project
To create a **comprehensive analytical framework** that:
- Cleans and processes complex mutual fund data
- Identifies performance patterns and investment opportunities
- Provides actionable insights for different investor segments
- Demonstrates end-to-end data analysis capabilities


## 🛠 Tech Stack
- **Programming**: Python (Pandas, NumPy, Matplotlib, Seaborn)
- **Database**: PostgreSQL
- **Data Processing**: SQLAlchemy, Data Cleaning, Feature Engineering
- **Visualization**: Plotly, Matplotlib, Seaborn
- **Tools**: Jupyter Notebook, PostgreSQL Workbench

## 📁 Dataset

- **Source**: [🔗 View Dataset on GitHub](https://github.com/InertExpert2911/Mutual_Fund_Data)
*   **Initial Dimensions:** 16,124 rows and 16 columns.
*   **Key Original Features:**
    *   `Scheme_Code`, `Scheme_Name`, `AMC` (Asset Management Company)
    *   `Scheme_Type`, `Scheme_Category`
    *   `NAV` (Net Asset Value), `Latest_NAV_Date`
    *   `Average_AUM_Cr` (Average Assets Under Management in Crores)
    *   `Scheme_Min_Amt` (Minimum Investment Amount)
    *   `Launch_Date`, `Closure_Date`
    *   Various ISIN columns.
- **Time Period**: Historical data up to 2025

## 🔧 Data Processing & Cleaning Steps

The data cleaning process was methodical and justified, ensuring the dataset's integrity was maintained.

- Initial Data Inspection
- Irrelevant Column Removal
- Data Standardization
- Date Column Handling
- Investment Amount Cleaning
- Handling Missing Values & Final Filtering
- Feature Engineering
- Final Dataset
- **Final Dimensions:** 14,048 rows and 14 columns.
- The dataset is now clean, structured, and analysis-ready.

## 📈 Exploratory Data Analysis (EDA) Report

- **AMC-wise Fund Count:** HDFC, ICICI, and SBI offer the highest number of schemes.

- **Top NAV Schemes:** IL&FS Infrastructure Debt Fund schemes dominate the top NAV list; strong outliers present.

- **Category-wise Scheme Count:** Liquid Funds, Index Funds, and Sectoral/Thematic Funds are the most common categories.

- **NAV Distribution:** Most NAV values are below ₹50; distribution is heavily right-skewed.

- **AUM Distribution:** Most funds have low AUM; a few large funds dominate total assets.

- **Category-wise Avg NAV:** Equity categories, especially Large & Mid Cap, show the highest average NAV.

- **AMC-wise Total AUM:** SBI, ICICI, and HDFC lead in total AUM.

- **AUM vs NAV:** No strong relationship; high AUM does not mean high NAV.

- **Scheme-Type AUM vs NAV:** Close Ended schemes show extreme NAV values; Open Ended schemes cluster in low NAV ranges.

- **Launch Year vs Avg NAV:** Trend is inconsistent; spikes are caused by outlier schemes.

- **Launch Trend:** Number of schemes launched increases over time, especially around 2018.

- **Active vs Closed Schemes:** Active schemes are far higher than closed ones.

- **Top AMCs by Avg AUM:** PPFAS has the highest average AUM, followed by HDFC and SBI.


## 📋 Key Insight
- A few AMCs dominate most of the industry in both scheme count and AUM.

- NAV is not a strong indicator of fund size — AUM and NAV show weak correlation.

- NAV and AUM distributions are heavily right-skewed due to outliers.

- Equity categories consistently show higher average NAVs than debt categories.

- Close Ended schemes behave differently and produce extreme NAV values.

- Mutual fund launches have grown significantly, especially after 2018.

- Most schemes in the dataset are still active and running.

- PPFAS, SBI, ICICI, and HDFC manage some of the largest asset volumes in the market.


## Database Integration
After completing the initial exploration, the cleaned dataset was imported into PostgreSQL for structured storage and further analysis. Using PostgreSQL allowed efficient querying, aggregation, and performance analysis across AMC, category, NAV, and AUM dimensions.

### Key Insights From PostgreSQL (Analysis)

- **Highest NAV Schemes:** Top NAV rankings are fully dominated by IL&FS Infrastructure Debt Fund series.

- **AMC With Highest AUM:** SBI Funds Management Limited has the highest total AUM in the dataset.

- **AMC With Highest Average NAV:** IL&FS Infra Asset Management Limited has the highest average NAV by a huge margin compared to all other AMCs.

- **Category With Highest Average NAV:** The Income category has the highest average NAV among all scheme categories.

- **Category With Highest AUM:** The “Other ETFs” category manages the highest total AUM across all scheme categories.

- **The Top 10 Schemes by AUM** 
    - **SBI Nifty 50 ETF** 
    - **SBI BSE Sensex ETF** 
    - **Parag Parikh Flexi Cap Fund** 
    - **HDFC Balanced Advantage Fund** 
    - **HDFC Mid Cap Fund** 
    - **HDFC Flexi Cap Fund** 
    - **SBI Equity Hybrid Fund** 
    - **ICICI Prudential Large Cap Fund**
    - **Kotak Arbitrage Fund** 
    - **SBI Liquid Fund**

- **Launch Year vs Average NAV:** Average NAV varies sharply by launch year, with a few years (like 2013 and 2014) showing unusually high NAV spikes compared to the rest.

- **Launched Schemes:** The number of launched schemes rises sharply over time, with major peaks in years like 2018, 2014, and 2019 showing heavy new fund activity.

- **Average NAV: Active vs Closed:** Active schemes have a much higher average NAV (2107.10) compared to closed schemes (267.85). Also there are 10,551 active schemes compared to 3,497 closed schemes, showing most schemes are still active.

- **AMC With Most Active Schemes:** ICICI Prudential AMC has the highest number of active schemes (2458)

- **Top AMCs by Average AUM per Scheme:** The highest average AUM per scheme is led by large ETFs like SBI Nifty 50 ETF and SBI Sensex ETF, with SBI dominating the top positions.

- **Highest NAV Growth Schemes:** IL&FS Infrastructure Debt Fund series shows the highest NAV growth scores, far ahead of all other schemes.

- **Best-Performing Scheme in Each AMC:** Across AMCs, the top-performing schemes are mostly liquid and money-market funds, except IL&FS which leads with a very high NAV debt fund.

- **Top 5 AMCs with the Highest Average NAV**
    - **IL&FS Infra Asset Management Ltd**
    - **Invesco Asset Management (India) Private Limited**
    - **Trust Asset Management Private Limited**
    - **Wealth Company Asset Management Holdings Pvt Ltd**
    - **PPFAS Asset Management Pvt. Ltd.**


- **Scheme Age Performance**
    - Old (>10 yrs): Highest average NAV (3277.86) and strong AUM (986.07 Cr) with 5728 schemes.
    - Mid (5–10 yrs): Moderate performance with avg NAV (853.60) and AUM (252.07 Cr) across 4829 schemes.
    - New (0–5 yrs): Lowest avg NAV (77.63) but similar AUM (254.35 Cr) with 3491 schemes.

- **Most Consistent AMCs:** **Motilal Oswal**, **Navi AMC**, and **Zerodha AMC** show the most consistent NAV performance, with low NAV volatility across all their schemes.

- **AV Tier-wise Performance**
    - Premium (>200): High average AUM (2170.22 Cr) but lower active percentage (59.64%) with very high minimum investment levels.
    - High (100–200): Highest average AUM (2320.66 Cr) with moderate minimum investment and 64.46% active schemes.
    - Medium (50–99): Mid-range AUM (1720.98 Cr) and moderate investment needs with 53.54% active schemes.
    - Low (<50): Largest number of schemes, low AUM (197.47 Cr), and the highest active percentage (78.76%).

- **High NAV but Low AUM Schemes:** Most of these schemes especially IL&FS debt funds and 1-crore-AUM liquid funds show unusually high NAV despite very small asset bases, indicating under-invested but potentially high-value opportunities.

- **Scheme Age Performance Breakdown**
    - Old (>10 yrs): Highest average NAV (3277.86) and strong AUM (986.07 Cr) with the largest scheme count.
    - Mid (5–10 yrs): Moderate NAV (853.60) and mid-range AUM (252.07 Cr) across a large number of schemes.
    - New (0–5 yrs): Very low average NAV (77.63) but similar AUM levels (254.35 Cr) compared to mid-age schemes.

---


**This project demonstrates my ability to clean complex financial datasets, perform detailed EDA, and generate meaningful insights using SQL and Python.**
**It reflects end-to-end data analyst skills from raw data to structured insights and database integration.**

---

- **Author:** **Mohammed Adil Ansari**
- **Connet with me**: [LinkedIn](https://www.linkedin.com/in/adilansari07/)