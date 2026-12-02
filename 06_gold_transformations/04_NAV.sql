TRUNCATE TABLE gold.nav;

INSERT INTO gold.nav (
    op_date,
    cl_date,
    fund_id,
    investor_id,
    investor_shares,
    total_investor_shares,
    fund_ownership_percentage,
    total_fund_pnl,
    pnl_investor_allocation,
    total_gav,
    gav_investor_allocation,
    total_fund_exp,
    exp_investor_allocation,
    total_admin,
    admin_investor_allocation,
    total_management,
    management_investor_allocation,
    total_nav,
    nav_investor_allocation
)
WITH investor_capital AS (
    SELECT 
        fund_id,
        investor_id,
        SUM(COALESCE(subs_amount, 0)) AS investor_shares,
        SUM(SUM(COALESCE(subs_amount, 0))) OVER (PARTITION BY fund_id) AS total_investor_shares
    FROM silver.subs_reds
    WHERE investment_date <= DATE '2026-12-31'
    GROUP BY fund_id, investor_id
),
fund_pnl AS (
    SELECT 
        fund_id,
        SUM(pnl) AS total_fund_pnl
    FROM gold.pnl
    WHERE op_date = DATE '2026-11-30' 
      AND cl_date = DATE '2026-12-31'
    GROUP BY fund_id
),
fund_expenses AS (
    SELECT 
        fund_id,
        SUM(amount) AS total_fund_exp
    FROM silver.expenses
    WHERE exp_date <= DATE '2026-12-31'
    GROUP BY fund_id
),
fund_level_calc AS (
    SELECT 
        ic.fund_id,
        ic.investor_id,
        ic.investor_shares,
        ic.total_investor_shares,
        CASE 
            WHEN ic.total_investor_shares > 0 
            THEN ic.investor_shares / ic.total_investor_shares 
            ELSE 0 
        END AS ownership_pct,
        COALESCE(fp.total_fund_pnl, 0) AS total_fund_pnl,
        COALESCE(fe.total_fund_exp, 0) AS total_fund_exp,
        -- Total GAV = Total Investor Shares + Total Fund PnL
        (ic.total_investor_shares + COALESCE(fp.total_fund_pnl, 0)) AS total_gav
    FROM investor_capital ic
    LEFT JOIN fund_pnl fp ON ic.fund_id = fp.fund_id
    LEFT JOIN fund_expenses fe ON ic.fund_id = fe.fund_id
)
SELECT 
    DATE '2026-11-30' AS op_date,
    DATE '2026-12-31' AS cl_date,
    fund_id,
    investor_id,
    investor_shares,
    total_investor_shares,
    ownership_pct AS fund_ownership_percentage,
    total_fund_pnl,
    total_fund_pnl * ownership_pct AS pnl_investor_allocation,
    total_gav,
    total_gav * ownership_pct AS gav_investor_allocation,
    total_fund_exp,
    total_fund_exp * ownership_pct AS exp_investor_allocation,
    -- Admin fee = 2% flat rate
    total_gav * 0.02 AS total_admin,
    (total_gav * 0.02) * ownership_pct AS admin_investor_allocation,
    -- Management fee = 20% flat rate
    total_gav * 0.20 AS total_management,
    (total_gav * 0.20) * ownership_pct AS management_investor_allocation,
    -- Total NAV = Total GAV - Expenses - Admin - Management
    (total_gav - total_fund_exp - (total_gav * 0.02) - (total_gav * 0.20)) AS total_nav,
    (total_gav - total_fund_exp - (total_gav * 0.02) - (total_gav * 0.20)) * ownership_pct AS nav_investor_allocation
FROM fund_level_calc;
