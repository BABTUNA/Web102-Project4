INSERT INTO customers (customer_id, email, display_name, created_at)
OVERRIDING SYSTEM VALUE VALUES
    (1, 'ada@example.com', 'Ada Lovelace', '2022-01-10 09:00:00+00'),
    (2, 'grace@example.com', 'Grace Hopper', '2022-02-12 10:00:00+00'),
    (3, 'alan@example.com', 'Alan Turing', '2022-03-14 11:00:00+00');

INSERT INTO categories (category_id, parent_id, name)
OVERRIDING SYSTEM VALUE VALUES
    (1, NULL, 'Electronics'),
    (2, 1, 'Keyboards'),
    (3, 1, 'Monitors'),
    (4, NULL, 'Office');

INSERT INTO products (product_id, category_id, sku, name, description, price, active)
OVERRIDING SYSTEM VALUE VALUES
    (1, 2, 'KEY-001', 'Compact Keyboard', 'Wired 75 percent keyboard', 59.00, true),
    (2, 2, 'KEY-002', 'Mechanical Keyboard', 'Hot-swappable switches', 109.00, true),
    (3, 3, 'MON-001', '24-inch Monitor', '1080p IPS display', 179.00, true),
    (4, 4, 'DSK-001', 'Desk Mat', 'Large fabric desk mat', 24.50, true),
    (5, 4, 'OLD-001', 'Archived Stand', 'Discontinued monitor stand', 35.00, false);

INSERT INTO inventory (product_id, quantity, updated_at) VALUES
    (1, 25, '2022-05-20 08:00:00+00'),
    (2, 12, '2022-05-20 08:00:00+00'),
    (3, 8, '2022-05-20 08:00:00+00'),
    (4, 40, '2022-05-20 08:00:00+00'),
    (5, 0, '2022-05-20 08:00:00+00');

INSERT INTO customer_orders (order_id, customer_id, status, ordered_at)
OVERRIDING SYSTEM VALUE VALUES
    (1, 1, 'paid', '2022-05-21 14:00:00+00'),
    (2, 2, 'shipped', '2022-05-22 16:30:00+00'),
    (3, 1, 'pending', '2022-05-23 09:15:00+00');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 1, 59.00),
    (1, 4, 2, 24.50),
    (2, 3, 1, 179.00),
    (3, 2, 1, 109.00);

SELECT setval(pg_get_serial_sequence('customers', 'customer_id'), 3);
SELECT setval(pg_get_serial_sequence('categories', 'category_id'), 4);
SELECT setval(pg_get_serial_sequence('products', 'product_id'), 5);
SELECT setval(pg_get_serial_sequence('customer_orders', 'order_id'), 3);
