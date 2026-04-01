# -bch-usd-market-analysis
Analytical dashboard on Bitcoin Cash (BCH/USD) market regimes — volatility, volume, and closing performance | Python → SQL → Power BI


# BCH/USD Market Regime Analysis Dashboard

> Analytical project exploring how daily volatility and trading volume
> influence Bitcoin Cash closing performance,
> and which market regimes concentrate the highest opportunities and risks.

## 1. Project Overview

Bitcoin Cash (BCH/USD) is a highly volatile digital asset whose market
behavior is difficult to interpret without structured analytical tools.
This project delivers a decision-support dashboard that classifies market
regimes (bullish, bearish, neutral) based on historical price and volume
data, enabling managers and executives to make data-driven allocation
and monitoring decisions — with no machine learning, no prediction,
only measurable business insights.

Business question:
> "To what extent do daily volatility and trading volume in BCH/USD
> influence closing performance, and which market regimes concentrate
> the most significant opportunities and risks?"


## 2. Dataset

| Criteria        | Detail                              |
|-----------------|-------------------------------------|
| Source          | Yahoo Finance — BCH/USD daily data  |
| Rows            | 322 daily observations              |
| Initial columns | 7 raw variables                     |
| Final columns   | 13 variables after feature engineering |
| Variables       | Date, Open, High, Low, Close, Adj Close, Volume |
| Missing values  | None                                |
| Outliers        | Kept — real market events           |



## 3. Tools & Technologies

| Tool                  | Role in pipeline                                      |
|-----------------------|-------------------------------------------------------|
| Python (pandas)       | Data loading, cleaning, feature engineering, export   |
| MySQL Workbench       | Data storage, SQL analytical queries                  |
| Power BI              | Interactive decision-support dashboard                |
| Gamma                 | Executive presentation of key insights                |



## 4. Project Steps

1. Loading & Exploration (Python)
   Loaded the raw CSV into pandas. Audited variable types, missing
   values, and outliers using the IQR method. Confirmed 322 clean rows
   with no missing values. Extreme price and volume values were kept
   as real market events.

2. Cleaning & Feature Engineering (Python)
   Converted Date to datetime. Rounded floats to 2 decimals.
   Removed the redundant Adj Close column. Renamed all columns
   to business-friendly snake_case labels readable in Power BI
   without technical background.
   Created 6 business variables:
   - `volatility_daily` — intraday risk in %
   - `daily_performance` — daily gain/loss in %
   - `market_regime` — bullish / bearish / neutral classification
   - `volume_signal` — high vs low volume signal (20-day rolling avg)
   - `year`, `month`, `quarter` — time segmentation axes

3. SQL Analysis (MySQL Workbench)
   Imported the cleaned dataset into MySQL via SQLAlchemy.
   Ran 10 analytical queries covering:
   volatility by regime, closing performance by regime,
   volume signal vs performance, market regime distribution,
   top 10 volatility days, monthly seasonality,
   quarterly bullish concentration, volume × regime cross-analysis,
   yearly volatility ranking, and closing price by regime × quarter.

4. Decision Dashboard (Power BI)
   Built a 3-page dashboard:
   - Page 1: Market overview — KPI cards, price trend, regime distribution
   - Page 2: Volatility & risk — intraday risk tracking, yearly comparison
   - Page 3: Volume & opportunities — volume signal vs performance
   5 slicers: date range, market regime, volume signal, year, quarter.
   20+ DAX measures covering performance, volatility, closing price,
   volume, and regime distribution percentages.

5. Report & Presentation (Gamma)
   Produced a professional analytical report structured in 5 sections
   (Project Overview, Dataset Summary, EDA, SQL Analysis,
   Business Recommendations) and an executive presentation
   for portfolio and recruiter audiences.


## 5. Dashboard Preview

The dashboard covers 3 analytical pages:
- Page 1 gives an immediate market health reading via KPI cards,
  price trend line chart, and regime donut chart.
- Page 2 tracks volatility peaks and yearly risk levels
  to support active monitoring decisions.
- Page 3 evaluates volume signals as opportunity or risk indicators
  across market regimes and quarters.


## 6. Key Results & Insights

1. Bearish regimes concentrate the highest intraday volatility
   — risk is not symmetric across market phases,
   justifying differentiated monitoring thresholds per regime.

2. High trading volume amplifies price moves in both directions
   — volume alone is not a reliable bullish signal
   and must be crossed with market regime before any allocation decision.

3. Monthly seasonality reveals structurally positive and negative periods
   — historical patterns support a calendar-based allocation strategy
   focused on historically bullish months.

4. The top 10 most volatile days are concentrated in identifiable stress periods
   — building an extreme event reference base enables
   proactive risk management for similar future configurations.

5. Market regime classification (±1% threshold) provides a simple,
   defensible segmentation readable by non-technical executives
   directly in the Power BI dashboard without analytical support.


## 7. How to Run

**Prerequisites**

- Python 3.8+
- Libraries : `pandas`, `sqlalchemy`, `pymysql`
- MySQL Workbench installed and running locally
- Power BI Desktop (free)

**Steps**

1. Clone the repository
```bash
   git clone https://github.com/your-username/bch-usd-market-analysis.git
   cd bch-usd-market-analysis
```

2. Install Python dependencies
```bash
   pip install pandas sqlalchemy pymysql
```

3. Run the Python notebook
```
   Open BCH_Analysis.ipynb in Jupyter Notebook
   Run all cells sequentially
   Output : BCHUSD.csv
```

4. Import into MySQL
```
   Update credentials in the SQLAlchemy connection string
   Run the import cell — table bchusd_clean is created automatically
```

5. Run SQL queries
```
   Open MySQL Workbench
   Connect to your local instance
   Run the 10 queries from the sql/queries.sql file
```

6. Open the dashboard
```
   Open BCH_Dashboard.pbix in Power BI Desktop
   Refresh data source → point to your MySQL local instance
```

Dataset

> Pblic source : Kaggle
> File included in repository : `BCH-USD.csv`


## Author

ESMEL
Data Analyst | Python • SQL • Power BI
[LinkedIn](www.linkedin.com/in/esmel-amari) •
