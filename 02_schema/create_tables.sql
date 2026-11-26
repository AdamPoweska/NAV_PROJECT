-- SCHEMA
CREATE TABLE funds (
	fund_id SERIAL PRIMARY KEY,
	fund_name VARCHAR(100) NOT NULL
);

CREATE TABLE securities (
	sec_id SERIAL PRIMARY KEY,
    sec_name VARCHAR(100) NOT NULL,
	sec_type VARCHAR(100) NOT NULL,
	currency VARCHAR(3) NOT NULL,
	accrual_rate REAL
)

CREATE TABLE pricing (
	sec_id INTEGER REFERENCES securities(sec_id),
	sec_name VARCHAR REFERENCES securities(sec_name),
	currency VARCHAR REFERENCES securities(currency),
	sec_price REAL NOT NULL,
	sec_price_date DATE NOT NULL -- zastanowić się czy to jest ok
)

CREATE TABLE trades (
    trade_id SERIAL PRIMARY KEY,
    trade_ext_id VARCHAR(100) NOT NULL,
	fund_id INTEGER REFERENCES funds(fund_id),
	fund_name VARCHAR REFERENCES funds(fund_name),
	security_id VARCHAR(100) NOT NULL,
	security_name VARCHAR(100) NOT NULL,
	currency VARCHAR(3) NOT NULL,
	qty REAL NOT NULL,
	price REAL NOT NULL,
	fee REAL,
	accrual REAL
);

CREATE TABLE expenses (
	exp_id SERIAL PRIMARY KEY,
	exp_cathegory VARCHAR(100) NOT NULL,
	fund_id INTEGER REFERENCES funds(fund_id),
	fund_name VARCHAR REFERENCES funds(fund_name),
	amount REAL NOT NULL,
	currency VARCHAR(3) NOT NULL
);

-- w sumie PNL powinien być tworzony na bierząco przy każdym zapytaniu
CREATE TABLE profit_and_loss (
	fund_id INTEGER REFERENCES funds(fund_id),
	fund_name VARCHAR REFERENCES funds(fund_name),
	sec_id INTEGER REFERENCES securities(sec_id),
	sec_name VARCHAR REFERENCES securities(sec_name),
	
);

