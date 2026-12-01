--SELECT
--    schema_name
-- FROM information_schema.schemata;
-- WHERE schema_name = 'bronze';

--SELECT table_name 
--FROM information_schema.tables 
--WHERE table_schema = 'bronze';

--SELECT * 
--FROM bronze.securities 
--WHERE TRIM(sec_id) IN (
--	SELECT TRIM(sec_id)
--	FROM bronze.securities
--	GROUP BY TRIM(sec_id)
--	HAVING COUNT(*) > 1
--)
--ORDER BY sec_name;

-- Szybki test jakości danych (Data Quality Check) w warstwie SILVER
SELECT 'Ujemne lub zerowe ceny w pricing' AS test, COUNT(*) AS bledy
FROM silver.pricing WHERE sec_price <= 0

UNION ALL
SELECT 'Daty rozliczenia (settle_date) wcześniejsze niż trade_date', COUNT(*)
FROM silver.trades WHERE settle_date < trade_date

UNION ALL
SELECT 'Ujemne lub zerowe kwoty kosztów w expenses', COUNT(*)
FROM silver.expenses WHERE amount <= 0

UNION ALL
SELECT 'Wiersze w subs_reds bez ani wpłaty (subs), ani wypłaty (reds)', COUNT(*)
FROM silver.subs_reds WHERE COALESCE(subs_amount, 0) = 0 AND COALESCE(reds_amount, 0) = 0

UNION ALL
SELECT 'Nietypowe kody walut (długość różna od 3 znaków)', COUNT(*)
FROM silver.trades WHERE LENGTH(currency) <> 3;
