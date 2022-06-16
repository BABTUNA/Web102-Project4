-- Case-insensitive customer lookup.
CREATE INDEX customers_email_lower_idx ON customers (lower(email));

-- Recent orders for one customer.
CREATE INDEX customer_orders_customer_date_idx
ON customer_orders (customer_id, ordered_at DESC);

-- Foreign-key joins from order items to products.
CREATE INDEX order_items_product_idx ON order_items (product_id);

-- Small working set used by the active catalog endpoint.
CREATE INDEX products_active_price_idx
ON products (price, product_id)
WHERE active = true;

-- Low-stock report avoids indexing rows that are not actionable.
CREATE INDEX inventory_low_stock_idx
ON inventory (quantity, product_id)
WHERE quantity < 10;

-- Prefix searches on normalized SKUs.
CREATE INDEX products_sku_lower_pattern_idx
ON products (lower(sku) text_pattern_ops);

ANALYZE customers;
ANALYZE products;
ANALYZE inventory;
ANALYZE customer_orders;
ANALYZE order_items;
