-- 1. Holding
CREATE TABLE IF NOT EXISTS gold.holding (
    valuation_date DATE NOT NULL,
    fund_id VARCHAR(100) NOT NULL,
    sec_id INTEGER NOT NULL,
    ccy VARCHAR(3) NOT NULL,
    qty NUMERIC(28, 10) NOT NULL,
    price NUMERIC(28, 10) NOT NULL,
    accrual NUMERIC(28, 10),
    PRIMARY KEY (valuation_date, fund_id, sec_id)
);

-- 2. PnL
CREATE TABLE IF NOT EXISTS gold.pnl (
    op_date DATE NOT NULL,
    cl_date DATE NOT NULL,
    fund_id VARCHAR(100) NOT NULL,
    sec_id INTEGER NOT NULL,
    ccy VARCHAR(3) NOT NULL,
    qty NUMERIC(28, 10) NOT NULL,
    op_date_price NUMERIC(28, 10) NOT NULL,
    cl_date_price NUMERIC(28, 10) NOT NULL,
    accrual NUMERIC(28, 10),
    pnl NUMERIC(28, 10) NOT NULL,
    PRIMARY KEY (op_date, cl_date, fund_id, sec_id)
);

-- 3. NAV
CREATE TABLE IF NOT EXISTS gold.nav (
    op_date DATE NOT NULL,
    cl_date DATE NOT NULL,
    fund_id VARCHAR(100) NOT NULL,
    investor_id INTEGER NOT NULL,
    investor_shares NUMERIC(28, 4) NOT NULL,
    total_investor_shares NUMERIC(28, 4) NOT NULL,
    fund_ownership_percentage NUMERIC(18, 10) NOT NULL,
    total_fund_pnl NUMERIC(28, 4) NOT NULL,
    pnl_investor_allocation NUMERIC(28, 4) NOT NULL,
    total_gav NUMERIC(28, 4) NOT NULL,
    gav_investor_allocation NUMERIC(28, 4) NOT NULL,
    total_fund_exp NUMERIC(28, 4) NOT NULL,
    exp_investor_allocation NUMERIC(28, 4) NOT NULL,
    total_admin NUMERIC(28, 4) NOT NULL,
    admin_investor_allocation NUMERIC(28, 4) NOT NULL,
    total_management NUMERIC(28, 4) NOT NULL,
    management_investor_allocation NUMERIC(28, 4) NOT NULL,
    total_nav NUMERIC(28, 4) NOT NULL,
    nav_investor_allocation NUMERIC(28, 4) NOT NULL,
    PRIMARY KEY (op_date, cl_date, fund_id, investor_id)
);
