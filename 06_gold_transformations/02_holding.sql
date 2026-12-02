TRUNCATE TABLE gold.holding;

INSERT INTO gold.holding (
    valuation_date,
    fund_id,
    sec_id,
    ccy,
    qty,
    price,
    accrual
)
WITH aggregated_trades AS (
    SELECT 
        fund_id,
        sec_id,
        MAX(currency) AS ccy,
        SUM(quantity) AS total_qty,
        SUM(
            - ((COALESCE(accrual_rate, 0) / 100.0) * ((settle_date - trade_date) / 360.0)) * quantity
        ) AS total_accrual
    FROM silver.trades
    WHERE trade_date <= DATE '2026-12-31'
    GROUP BY fund_id, sec_id
)
SELECT 
    DATE '2026-12-31' AS valuation_date,
    t.fund_id,
    t.sec_id,
    t.ccy,
    t.total_qty AS qty,
    p.sec_price AS price,
    t.total_accrual AS accrual
FROM aggregated_trades t
JOIN silver.pricing p 
    ON t.sec_id = p.sec_id 
   AND p.sec_price_date = DATE '2026-12-31';
