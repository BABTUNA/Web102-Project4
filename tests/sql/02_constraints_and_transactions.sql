BEGIN;

DO $$
BEGIN
    BEGIN
        INSERT INTO products (sku, name, price) VALUES ('BAD-PRICE', 'Bad Price', -1);
        RAISE EXCEPTION 'negative price was accepted';
    EXCEPTION WHEN check_violation THEN
        NULL;
    END;

    BEGIN
        INSERT INTO customers (email, display_name)
        VALUES ('ada@example.com', 'Duplicate Ada');
        RAISE EXCEPTION 'duplicate email was accepted';
    EXCEPTION WHEN unique_violation THEN
        NULL;
    END;

    BEGIN
        UPDATE inventory SET quantity = -1 WHERE product_id = 1;
        RAISE EXCEPTION 'negative inventory was accepted';
    EXCEPTION WHEN check_violation THEN
        NULL;
    END;
END
$$;

SAVEPOINT before_adjustment;
UPDATE inventory SET quantity = quantity - 5 WHERE product_id = 1;
ROLLBACK TO SAVEPOINT before_adjustment;

DO $$
DECLARE
    current_quantity integer;
BEGIN
    SELECT quantity INTO current_quantity FROM inventory WHERE product_id = 1;
    IF current_quantity <> 25 THEN
        RAISE EXCEPTION 'savepoint rollback left quantity at %', current_quantity;
    END IF;
END
$$;

ROLLBACK;
