-- Inventory data quality checks
SELECT 'negative_stock' AS check_name, COUNT(*) AS failures
FROM warehouse_inventory WHERE on_hand < 0
UNION ALL
SELECT 'missing_sku', COUNT(*)
FROM warehouse_inventory WHERE sku IS NULL;
