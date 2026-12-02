TRUNCATE TABLE gold.pnl;

INSERT INTO gold.pnl (
    op_date,
    cl_date,
    fund_id,
    sec_id,
    ccy,
    qty,
    op_date_price,
    cl_date_price,
    accrual,
    pnl
)
WITH positions AS (
    SELECT 
        fund_id,
        sec_id,
        MAX(currency) AS ccy,
        SUM(quantity) AS total_qty,
        SUM(quantity * price) / NULLIF(SUM(quantity), 0) AS avg_trade_price,
        SUM(
            - ((COALESCE(accrual_rate, 0) / 100.0) * ((settle_date - trade_date) / 360.0)) * quantity
        ) AS total_accrual
    FROM silver.trades
    WHERE trade_date <= DATE '2026-12-31'
    GROUP BY fund_id, sec_id
)
SELECT 
    DATE '2026-11-30' AS op_date,
    DATE '2026-12-31' AS cl_date,
    pos.fund_id,
    pos.sec_id,
    pos.ccy,
    pos.total_qty AS qty,
    COALESCE(p_op.sec_price, pos.avg_trade_price) AS op_date_price,
    p_cl.sec_price AS cl_date_price,
    pos.total_accrual AS accrual,
    (p_cl.sec_price - COALESCE(p_op.sec_price, pos.avg_trade_price)) * pos.total_qty AS pnl
FROM positions pos
LEFT JOIN silver.pricing p_op 
    ON pos.sec_id = p_op.sec_id 
   AND p_op.sec_price_date = DATE '2026-11-30'
JOIN silver.pricing p_cl 
    ON pos.sec_id = p_cl.sec_id 
   AND p_cl.sec_price_date = DATE '2026-12-31';