DO $$
DECLARE
    index_count integer;
    view_count integer;
    trigger_count integer;
BEGIN
    SELECT count(*) INTO index_count
    FROM pg_indexes
    WHERE schemaname = 'public'
      AND indexname IN (
          'customers_email_lower_idx',
          'customer_orders_customer_date_idx',
          'products_active_price_idx',
          'inventory_low_stock_idx'
      );
    IF index_count <> 4 THEN
        RAISE EXCEPTION 'expected 4 access-pattern indexes, found %', index_count;
    END IF;

    SELECT count(*) INTO view_count
    FROM information_schema.views
    WHERE table_schema = 'public'
      AND table_name IN ('product_sales_summary', 'inventory_status', 'customer_summary');
    IF view_count <> 3 THEN
        RAISE EXCEPTION 'expected 3 reporting views, found %', view_count;
    END IF;

    SELECT count(*) INTO trigger_count
    FROM information_schema.triggers
    WHERE trigger_name = 'order_item_inventory_trigger';
    IF trigger_count <> 2 THEN
        RAISE EXCEPTION 'expected insert/delete trigger events, found %', trigger_count;
    END IF;
END
$$;

BEGIN;
SELECT adjust_inventory(1, -2, 'capstone verification');

DO $$
DECLARE
    audit_rows integer;
BEGIN
    SELECT count(*) INTO audit_rows
    FROM inventory_audit
    WHERE reason = 'capstone verification';
    IF audit_rows <> 1 THEN
        RAISE EXCEPTION 'inventory adjustment was not audited';
    END IF;
END
$$;
ROLLBACK;

SELECT has_table_privilege('inventory_readonly', 'products', 'SELECT') AS readonly_can_select;
SELECT NOT has_table_privilege('inventory_readonly', 'products', 'UPDATE') AS readonly_cannot_update;
