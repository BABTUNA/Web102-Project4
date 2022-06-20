DO $$
DECLARE
    missing_tables integer;
BEGIN
    SELECT count(*)
    INTO missing_tables
    FROM (VALUES
        ('customers'), ('categories'), ('products'),
        ('inventory'), ('customer_orders'), ('order_items')
    ) AS expected(table_name)
    WHERE to_regclass('public.' || table_name) IS NULL;

    IF missing_tables <> 0 THEN
        RAISE EXCEPTION 'restore is missing % expected tables', missing_tables;
    END IF;
END
$$;

SELECT count(*) AS restored_products FROM products;
SELECT count(*) AS restored_orders FROM customer_orders;
