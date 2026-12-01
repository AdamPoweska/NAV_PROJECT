-- SILVER SCHEMA
CREATE TABLE IF NOT EXISTS silver.funds (
	fund_id VARCHAR(100) PRIMARY KEY,
	fund_name VARCHAR(100) NOT NULL,
	details VARCHAR(1000)
);

-- 1. Dimensions tables
CREATE TABLE IF NOT EXISTS silver.securities (
	sec_id INTEGER PRIMARY KEY,
    sec_name VARCHAR(100) NOT NULL,
	sec_type VARCHAR(100) NOT NULL,
	currency VARCHAR(3) NOT NULL,
	accrual_rate NUMERIC(20, 12)
);

CREATE TABLE IF NOT EXISTS silver.investors (
	investor_id	INTEGER PRIMARY KEY,
    investor_name VARCHAR(100) NOT NULL
);

-- 2. Facts tables
CREATE TABLE IF NOT EXISTS silver.pricing (
	sec_id INTEGER NOT NULL REFERENCES silver.securities(sec_id),
	currency VARCHAR(3) NOT NULL,
	sec_price NUMERIC(28, 10) NOT NULL,
	sec_price_date DATE NOT NULL,
	PRIMARY KEY (sec_id, sec_price_date)
);

CREATE TABLE IF NOT EXISTS silver.trades (
    trade_id INTEGER PRIMARY KEY,
    trade_ext_id VARCHAR(100) NOT NULL,
	fund_id VARCHAR(100) NOT NULL REFERENCES silver.funds(fund_id),
	sec_id INTEGER NOT NULL REFERENCES silver.securities(sec_id),
	currency VARCHAR(3) NOT NULL,
	quantity NUMERIC(28, 10) NOT NULL,
	price NUMERIC(28, 10) NOT NULL,
	accrual_rate NUMERIC(20, 12),
	trade_date DATE NOT NULL,
	settle_date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS silver.expenses (
	exp_id INTEGER PRIMARY KEY,
	exp_category VARCHAR(100) NOT NULL,
	fund_id VARCHAR(100) NOT NULL REFERENCES silver.funds(fund_id),
	exp_date DATE NOT NULL,
	amount NUMERIC(28, 10) NOT NULL,
	currency VARCHAR(3) NOT NULL
);

CREATE TABLE IF NOT EXISTS silver.subs_reds (
	sub_red_id SERIAL PRIMARY KEY,
	investor_id	INTEGER NOT NULL REFERENCES silver.investors(investor_id),
	fund_id VARCHAR(100) NOT NULL REFERENCES silver.funds(fund_id),
	investment_date DATE NOT NULL,
	subs NUMERIC(28, 10),
	reds NUMERIC(28, 10),
	subs_amount NUMERIC(28, 4),
	reds_amount NUMERIC(28, 4),
	currency VARCHAR(3) NOT NULL
);


