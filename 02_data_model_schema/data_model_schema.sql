-- DATA MODEL SCHEMA
CREATE TABLE funds (
	fund_id SERIAL PRIMARY KEY,
	fund_name VARCHAR(100) NOT NULL,
	details VARCHAR(1000) NOT NULL
);

CREATE TABLE securities (
	sec_id SERIAL PRIMARY KEY,
    sec_name VARCHAR(100) NOT NULL,
	sec_type VARCHAR(100) NOT NULL,
	currency VARCHAR(3) NOT NULL,
	accrual_rate REAL
);

CREATE TABLE pricing (
	sec_id INTEGER REFERENCES securities(sec_id),
	sec_name VARCHAR REFERENCES securities(sec_name),
	currency VARCHAR REFERENCES securities(currency),
	sec_price REAL NOT NULL,
	sec_price_date DATE NOT NULL -- zastanowić się czy to jest ok
);

CREATE TABLE holdings (
	holding_date DATE NOT NULL,
	fund_id INTEGER REFERENCES funds(fund_id),
	fund_name VARCHAR REFERENCES funds(fund_name),
	sec_id INTEGER REFERENCES securities(sec_id),
	sec_name VARCHAR REFERENCES securities(sec_name),
	quantity REAL NOT NULL,
	sec_price REAL REFERENCES pricing(sec_price),
	currency VARCHAR REFERENCES securities(currency),
	accrual REAL
);

CREATE TABLE trades (
    trade_id SERIAL PRIMARY KEY,
    trade_ext_id VARCHAR(100) NOT NULL,
	fund_id INTEGER REFERENCES funds(fund_id),
	fund_name VARCHAR REFERENCES funds(fund_name),
	sec_id VARCHAR(100) NOT NULL,
	sec_name VARCHAR(100) NOT NULL,
	currency VARCHAR(3) NOT NULL,
	quantity REAL NOT NULL,
	price REAL NOT NULL,
	accrual_rate REAL
);

CREATE TABLE expenses (
	exp_id SERIAL PRIMARY KEY,
	exp_cathegory VARCHAR(100) NOT NULL,
	fund_id INTEGER REFERENCES funds(fund_id),
	fund_name VARCHAR REFERENCES funds(fund_name),
	amount REAL NOT NULL,
	currency VARCHAR(3) NOT NULL
);

CREATE TABLE profit_and_loss (
	fund_id INTEGER REFERENCES funds(fund_id),
	fund_name VARCHAR REFERENCES funds(fund_name),
	start_date DATE NOT NULL,
	end_date DATE NOT NULL,
	sec_id INTEGER REFERENCES securities(sec_id),
	sec_name VARCHAR REFERENCES securities(sec_name),
	currency VARCHAR REFERENCES securities(currency),
	quantity REAL REFERENCES holdings(quantity),
	opening_price REAL REFERENCES pricing(sec_price),
	closing_price REAL REFERENCES pricing(sec_price),
	accrual REAL REFERENCES holdings(accrual),
	total_pnl REAL
);

CREATE TABLE investors (
	investor_id	SERIAL PRIMARY KEY,
    investor_name VARCHAR(100) NOT NULL,
);

CREATE TABLE subs_reds (
	investor_id	INTEGER REFERENCES investors(investor_id),
    investor_name VARCHAR(100) REFERENCES investors(investor_name),
	fund_id INTEGER REFERENCES funds(fund_id),
	fund_name VARCHAR REFERENCES funds(fund_name),
	investment_date DATE NOT NULL,
	subs BOOLEAN NOT NULL,
	reds BOOLEAN NOT NULL,
	subs_amount REAL,
	reds_amount REAL,
	currency VARCHAR(3) NOT NULL
);

CREATE TABLE nav (
	opening_date DATE NOT NULL,
	closing_date DATE NOT NULL,
	fund_id INTEGER REFERENCES funds(fund_id),
	fund_name VARCHAR REFERENCES funds(fund_name),
	investor_id	INTEGER REFERENCES investors(investor_id),
    investor_name VARCHAR(100) REFERENCES investors(investor_name),
	investor_opening_shares REAL NOT NULL,
	subs_amount REAL,
	reds_amount REAL,
	investor_closing_shares REAL NOT NULL,
	currency VARCHAR(3) NOT NULL,
	total_pnl REAL NOT NULL,
	fund_ownership DOUBLE PRECISION,
	pnl_allocation REAL NOT NULL,
	total_gav REAL NOT NULL,
	gav_allocation REAL NOT NULL,
	total_expenses REAL NOT NULL,
	expenses_allocation REAL NOT NULL,
	total_admin_fee REAL NOT NULL,
	admin_fee_allocation REAL NOT NULL,
	total_mgmt_fee REAL NOT NULL,
	mgmt_fee_allocation REAL NOT NULL,
	total_nav REAL NOT NULL,
	nav_allocation REAL NOT NULL
);
