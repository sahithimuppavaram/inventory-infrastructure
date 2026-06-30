-- Reconcile inventory between source-of-truth and warehouse system
SELECT s.sku,
       s.on_hand        AS source_qty,
       w.on_hand        AS warehouse_qty,
       s.on_hand - w.on_hand AS variance
FROM source_inventory s
JOIN warehouse_inventory w ON s.sku = w.sku
WHERE s.on_hand <> w.on_hand
ORDER BY ABS(s.on_hand - w.on_hand) DESC;
