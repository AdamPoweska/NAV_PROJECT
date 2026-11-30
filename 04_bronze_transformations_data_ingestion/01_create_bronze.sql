CREATE TABLE IF NOT EXISTS bronze.funds (
	fund_id TEXT,
	fund_name TEXT,
	details TEXT
);

CREATE TABLE IF NOT EXISTS bronze.securities (
	sec_id TEXT,
    sec_name TEXT,
	sec_type TEXT,
	currency TEXT,
	accrual_rate TEXT
);

CREATE TABLE IF NOT EXISTS bronze.pricing (
	sec_id TEXT,
	sec_name TEXT,
	currency TEXT,
	sec_price TEXT,
	sec_price_date TEXT
);

CREATE TABLE IF NOT EXISTS bronze.holdings (
	holding_date TEXT,
	fund_id TEXT,
	fund_name TEXT,
	sec_id TEXT,
	sec_name TEXT,
	quantity TEXT,
	sec_price TEXT,
	currency TEXT,
	accrual TEXT
);

CREATE TABLE IF NOT EXISTS bronze.trades (
    trade_id TEXT,
    trade_ext_id TEXT,
	fund_id TEXT,
	fund_name TEXT,
	sec_id TEXT,
	sec_name TEXT,
	currency TEXT,
	quantity TEXT,
	price TEXT,
	accrual_rate TEXT
);

CREATE TABLE IF NOT EXISTS bronze.expenses (
	exp_id TEXT,
	exp_cathegory TEXT,
	fund_id TEXT,
	fund_name TEXT,
	amount TEXT,
	currency TEXT
);

CREATE TABLE IF NOT EXISTS bronze.investors (
	investor_id	TEXT,
    investor_name TEXT
);

CREATE TABLE IF NOT EXISTS bronze.subs_reds (
	investor_id	TEXT,
    investor_name TEXT,
	fund_id TEXT,
	fund_name TEXT,
	investment_date TEXT,
	subs TEXT,
	reds TEXT,
	subs_amount TEXT,
	reds_amount TEXT,
	currency TEXT
);
