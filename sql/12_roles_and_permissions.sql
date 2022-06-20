-- Group roles do not log in. Deployment creates login roles separately and
-- grants one of these groups, keeping passwords out of this repository.
CREATE ROLE inventory_admin NOLOGIN;
CREATE ROLE inventory_app NOLOGIN;
CREATE ROLE inventory_analyst NOLOGIN;
CREATE ROLE inventory_readonly NOLOGIN;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO inventory_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO inventory_admin;

GRANT SELECT, INSERT, UPDATE ON customers, products, inventory,
    customer_orders, order_items TO inventory_app;
GRANT DELETE ON customer_orders, order_items TO inventory_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO inventory_app;
GRANT EXECUTE ON FUNCTION adjust_inventory(bigint, integer, text) TO inventory_app;

GRANT SELECT ON product_sales_summary, inventory_status, customer_summary
TO inventory_analyst;

GRANT SELECT ON customers, categories, products, inventory,
    customer_orders, order_items TO inventory_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT SELECT ON TABLES TO inventory_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL PRIVILEGES ON TABLES TO inventory_admin;

-- Example deployment-only commands:
-- CREATE ROLE api_login LOGIN PASSWORD :'api_password';
-- GRANT inventory_app TO api_login;
