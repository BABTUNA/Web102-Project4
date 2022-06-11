-- Checkout one unit while preventing another session from selling the same stock.
BEGIN;

SELECT product_id, quantity
FROM inventory
WHERE product_id = 2
FOR UPDATE;

UPDATE inventory
SET quantity = quantity - 1,
    updated_at = now()
WHERE product_id = 2 AND quantity >= 1;

INSERT INTO customer_orders (customer_id, status)
VALUES (3, 'pending')
RETURNING order_id;

-- Use the returned order ID in an interactive session.
-- INSERT INTO order_items (order_id, product_id, quantity, unit_price)
-- VALUES (:order_id, 2, 1, 109.00);

COMMIT;

-- Savepoints allow one optional item to fail without discarding the whole order.
BEGIN;
INSERT INTO customer_orders (customer_id, status) VALUES (2, 'pending');
SAVEPOINT before_optional_item;

-- This lab intentionally uses a missing product.
-- INSERT INTO order_items (order_id, product_id, quantity, unit_price)
-- VALUES (:order_id, 9999, 1, 5.00);
-- ROLLBACK TO SAVEPOINT before_optional_item;

COMMIT;

-- Concurrency exercise:
-- 1. Open two psql sessions and begin a transaction in each.
-- 2. Run SELECT ... FOR UPDATE for the same inventory row in session A.
-- 3. Repeat in session B and observe that it waits.
-- 4. Commit A, then inspect the value seen by B before committing it.
