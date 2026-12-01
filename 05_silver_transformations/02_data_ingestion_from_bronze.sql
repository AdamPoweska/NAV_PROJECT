-- 1. Dimensions tables

-- 1.1 FUNDS
INSERT INTO silver.funds (
    fund_id,
    fund_name,
    details
)
SELECT 
    TRIM(fund_id),
    TRIM(fund_name),
    NULLIF(TRIM(details), '')
FROM bronze.funds;

-- 1.2 SECURITIES
INSERT INTO silver.securities (
    sec_id,
    sec_name,
    sec_type,
    currency,
    accrual_rate
)
SELECT DISTINCT ON (NULLIF(TRIM(sec_id), '')::INTEGER)
    NULLIF(TRIM(sec_id), '')::INTEGER AS id,
    TRIM(sec_name),
    TRIM(sec_type),
    UPPER(TRIM(currency)),
    REPLACE(NULLIF(TRIM(accrual_rate), ''), ',', '.')::NUMERIC(20, 12)
FROM bronze.securities
WHERE NULLIF(TRIM(sec_id), '') IS NOT NULL
ORDER BY 
    NULLIF(TRIM(sec_id), '')::INTEGER,
    NULLIF(TRIM(accrual_rate), '') NULLS LAST; -- we prefer trades with accruals


-- 1.3 INVESTORS
INSERT INTO silver.investors (
    investor_id,
    investor_name
)
SELECT 
    NULLIF(TRIM(investor_id), '')::INTEGER,
    TRIM(investor_name)
FROM bronze.investors;


-- 2. Facts tables

-- 2.1 PRICING
INSERT INTO silver.pricing (
    sec_id,
    currency,
    sec_price,
    sec_price_date
)
SELECT DISTINCT ON (NULLIF(TRIM(sec_id), '')::INTEGER)
    NULLIF(TRIM(sec_id), '')::INTEGER AS id,
    UPPER(TRIM(currency)),
    REPLACE(NULLIF(TRIM(sec_price), ''), ',', '.')::NUMERIC(28, 10),
    TO_DATE(NULLIF(TRIM(sec_price_date), ''), 'DD.MM.YYYY')
FROM bronze.pricing
WHERE NULLIF(TRIM(sec_id), '') IS NOT NULL
ORDER BY
	NULLIF(TRIM(sec_id), '')::INTEGER,
	REPLACE(NULLIF(TRIM(sec_price), ''), ',', '.')::NUMERIC(28, 10);

-- 2.2 TRADES
INSERT INTO silver.trades (
    trade_id,
    trade_ext_id,
    fund_id,
    sec_id,
    currency,
    quantity,
    price,
    accrual_rate,
    trade_date,
    settle_date
)
SELECT DISTINCT ON (NULLIF(TRIM(trade_id), '')::INTEGER)
    NULLIF(TRIM(trade_id), '')::INTEGER AS id,
    TRIM(trade_ext_id),
    TRIM(fund_id),
    NULLIF(TRIM(sec_id), '')::INTEGER,
    UPPER(TRIM(currency)),
    REPLACE(NULLIF(TRIM(quantity), ''), ',', '.')::NUMERIC(28, 10),
    REPLACE(NULLIF(TRIM(price), ''), ',', '.')::NUMERIC(28, 10),
    REPLACE(NULLIF(TRIM(accrual_rate), ''), ',', '.')::NUMERIC(20, 12),
    TO_DATE(NULLIF(TRIM(trade_date), ''), 'DD.MM.YYYY'),
    TO_DATE(NULLIF(TRIM(settle_date), ''), 'DD.MM.YYYY')
FROM bronze.trades
ORDER BY
	NULLIF(TRIM(trade_id), '')::INTEGER,
	REPLACE(NULLIF(TRIM(quantity), ''), ',', '.')::NUMERIC(28, 10);

-- 2.3 EXPENSES
INSERT INTO silver.expenses (
    exp_id,
    exp_category,
    fund_id,
    exp_date,
    amount,
    currency
)
SELECT DISTINCT ON (NULLIF(TRIM(exp_id), '')::INTEGER)
    NULLIF(TRIM(exp_id), '')::INTEGER AS id,
    TRIM(exp_category),
    TRIM(fund_id),
    TO_DATE(NULLIF(TRIM(exp_date), ''), 'DD.MM.YYYY'),
    REPLACE(NULLIF(TRIM(amount), ''), ',', '.')::NUMERIC(28, 10),
    UPPER(TRIM(currency))
FROM bronze.expenses
ORDER BY
	NULLIF(TRIM(exp_id), '')::INTEGER,
	REPLACE(NULLIF(TRIM(amount), ''), ',', '.')::NUMERIC(28, 10);

-- 2.4 SUBS_REDS
INSERT INTO silver.subs_reds (
    investor_id,
    fund_id,
    investment_date,
    subs,
    reds,
    subs_amount,
    reds_amount,
    currency
)
SELECT 
    NULLIF(TRIM(investor_id), '')::INTEGER,
    TRIM(fund_id),
    TO_DATE(NULLIF(TRIM(investment_date), ''), 'DD.MM.YYYY'),
    REPLACE(NULLIF(TRIM(subs), ''), ',', '.')::NUMERIC(28, 10),
    REPLACE(NULLIF(TRIM(reds), ''), ',', '.')::NUMERIC(28, 10),
    REPLACE(NULLIF(TRIM(subs_amount), ''), ',', '.')::NUMERIC(28, 4),
    REPLACE(NULLIF(TRIM(reds_amount), ''), ',', '.')::NUMERIC(28, 4),
    UPPER(TRIM(currency))
FROM bronze.subs_reds;
