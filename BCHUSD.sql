-- Average daily volatility by market regime
SELECT
    market_regime,
    ROUND(AVG(daily_volatility), 2) AS average_volatility,
    COUNT(*)                               AS days_number
FROM bch_usd
GROUP BY market_regime
ORDER BY average_volatility DESC;

-- Average closing performance by market regime
SELECT
    market_regime,
    ROUND(AVG(daily_performance), 2) AS average_performance,
    ROUND(MAX(daily_performance), 2) AS max_performance,
    ROUND(MIN(daily_performance), 2) AS min_performance
FROM bch_usd
GROUP BY market_regime
ORDER BY average_performance DESC;


-- Average closing performance by volume signal
SELECT
    volume_signal,
    ROUND(AVG(daily_performance), 2) AS average_performance,
    ROUND(AVG(daily_volatility), 2)  AS average_volatility,
    COUNT(*)                               AS days_number
FROM bch_usd
GROUP BY volume_signal
ORDER BY average_performance DESC;


-- Market regime distribution in percentage
SELECT
    market_regime,
    COUNT(*)                                        AS days_number,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM bch_usd
GROUP BY market_regime
ORDER BY percentage DESC;


-- Top 10 most volatile days with market regime
SELECT
    date,
    daily_volatility,
    daily_performance,
    market_regime,
    volume_signal
FROM bch_usd
ORDER BY daily_volatility DESC
LIMIT 10;


-- Average closing performance by month
SELECT
    month,
    ROUND(AVG(daily_performance), 2) AS average_performance,
    ROUND(AVG(daily_volatility), 2)  AS average_volatility,
    COUNT(*)                               AS days_number
FROM bch_usd
GROUP BY month
ORDER BY month ASC;


-- Number of bullish days per quarter
SELECT
    quarter,
    COUNT(*)  AS bullish_days
FROM bch_usd
WHERE market_regime = 'Bullish'
GROUP BY quarter
ORDER BY bullish_days DESC;


-- Cross analysis of volume signal and market regime
SELECT
    volume_signal,
    market_regime,
    COUNT(*)                               AS days_number,
    ROUND(AVG(daily_performance), 2) AS average_performance
FROM bch_usd
GROUP BY volume_signal, market_regime
ORDER BY volume_signal, average_performance DESC;


-- Average daily volatility by year
SELECT
    year,
    ROUND(AVG(daily_volatility), 2) AS average_volatility,
    ROUND(MAX(daily_volatility), 2) AS max_volatility,
    COUNT(*)                              AS days_number
FROM bch_usd
GROUP BY year
ORDER BY average_volatility DESC;


-- Average closing price by market regime and quarter
SELECT
    market_regime,
    quarter,
    ROUND(AVG(close_price), 2)            AS average_closing_price,
    ROUND(AVG(daily_performance), 2) AS average_performance,
    COUNT(*)                               AS days_number
FROM bch_usd
GROUP BY market_regime, quarter
ORDER BY market_regime, quarter ASC;
