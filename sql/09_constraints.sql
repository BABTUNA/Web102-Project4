ALTER TABLE customers
    ADD CONSTRAINT customers_email_unique UNIQUE (email),
    ADD CONSTRAINT customers_email_not_blank CHECK (length(trim(email)) > 3),
    ADD CONSTRAINT customers_name_not_blank CHECK (length(trim(display_name)) > 0);

ALTER TABLE products
    ADD CONSTRAINT products_sku_unique UNIQUE (sku),
    ADD CONSTRAINT products_price_nonnegative CHECK (price >= 0),
    ADD CONSTRAINT products_name_not_blank CHECK (length(trim(name)) > 0);

ALTER TABLE inventory
    ADD CONSTRAINT inventory_quantity_nonnegative CHECK (quantity >= 0);

ALTER TABLE customer_orders
    ADD CONSTRAINT customer_orders_status_valid
    CHECK (status IN ('pending', 'paid', 'shipped', 'cancelled'));

ALTER TABLE order_items
    ADD CONSTRAINT order_items_quantity_positive CHECK (quantity > 0),
    ADD CONSTRAINT order_items_price_nonnegative CHECK (unit_price >= 0);

-- Deleting an order removes its line items, but deleting catalog or customer
-- data with history remains restricted.
ALTER TABLE order_items DROP CONSTRAINT order_items_order_id_fkey;
ALTER TABLE order_items
    ADD CONSTRAINT order_items_order_id_fkey
    FOREIGN KEY (order_id) REFERENCES customer_orders(order_id) ON DELETE CASCADE;

ALTER TABLE categories DROP CONSTRAINT categories_parent_id_fkey;
ALTER TABLE categories
    ADD CONSTRAINT categories_parent_id_fkey
    FOREIGN KEY (parent_id) REFERENCES categories(category_id) ON DELETE SET NULL;

CREATE UNIQUE INDEX categories_parent_name_unique
ON categories (coalesce(parent_id, 0), lower(name));
