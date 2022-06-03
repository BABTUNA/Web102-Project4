BEGIN;

DO $$
DECLARE
    customer_count integer;
    product_count integer;
    order_total numeric(10, 2);
BEGIN
    SELECT count(*) INTO customer_count FROM customers;
    IF customer_count <> 3 THEN
        RAISE EXCEPTION 'expected 3 customers, found %', customer_count;
    END IF;

    SELECT count(*) INTO product_count FROM products WHERE active = true;
    IF product_count <> 4 THEN
        RAISE EXCEPTION 'expected 4 active products, found %', product_count;
    END IF;

    SELECT sum(quantity * unit_price)
    INTO order_total
    FROM order_items
    WHERE order_id = 1;

    IF order_total <> 108.00 THEN
        RAISE EXCEPTION 'expected order 1 total 108.00, found %', order_total;
    END IF;
END
$$;

-- Foreign keys must reject order items for products that do not exist.
DO $$
BEGIN
    BEGIN
        INSERT INTO order_items (order_id, product_id, quantity, unit_price)
        VALUES (1, 9999, 1, 10.00);
        RAISE EXCEPTION 'missing product was accepted';
    EXCEPTION WHEN foreign_key_violation THEN
        NULL;
    END;
END
$$;

ROLLBACK;
