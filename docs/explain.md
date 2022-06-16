# Reading PostgreSQL query plans

Use representative data before comparing plans. The seed set is intentionally
small, so PostgreSQL may correctly prefer a sequential scan even when an index
exists.

## Customer order history

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, status, ordered_at
FROM customer_orders
WHERE customer_id = 1
ORDER BY ordered_at DESC
LIMIT 20;
```

Before `customer_orders_customer_date_idx`, a larger database sorts matching
rows after scanning orders. The compound index can locate one customer's rows
in the requested order and stop after twenty.

## Active catalog price range

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT product_id, sku, name, price
FROM products
WHERE active = true AND price BETWEEN 25 AND 100
ORDER BY price;
```

The partial index contains only active products. Compare estimated and actual
row counts; a large difference suggests stale statistics or skewed data.

## Checklist

1. Capture the plan before changing indexes.
2. Check total time, loops, rows, filters, and buffer reads.
3. Add one narrowly justified index.
4. Run `ANALYZE` and capture the plan again.
5. Consider write cost and disk usage before keeping the index.
