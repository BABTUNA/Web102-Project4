WITH order_totals AS (
    SELECT
        o.order_id,
        o.customer_id,
        o.ordered_at::date AS order_date,
        sum(oi.quantity * oi.unit_price) AS total
    FROM customer_orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY o.order_id, o.customer_id, o.ordered_at
)
SELECT
    order_id,
    customer_id,
    order_date,
    total,
    rank() OVER (ORDER BY total DESC) AS sales_rank,
    sum(total) OVER (ORDER BY order_date, order_id) AS running_revenue,
    avg(total) OVER (
        ORDER BY order_date, order_id
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS three_order_average
FROM order_totals
ORDER BY order_date, order_id;

-- Rank products within their category by revenue.
WITH product_sales AS (
    SELECT
        p.category_id,
        p.product_id,
        p.name,
        coalesce(sum(oi.quantity * oi.unit_price), 0) AS revenue
    FROM products AS p
    LEFT JOIN order_items AS oi ON oi.product_id = p.product_id
    GROUP BY p.category_id, p.product_id, p.name
)
SELECT *, dense_rank() OVER (PARTITION BY category_id ORDER BY revenue DESC) AS category_rank
FROM product_sales
ORDER BY category_id, category_rank;

-- Assign customers to their signup-month cohort.
SELECT
    customer_id,
    date_trunc('month', created_at)::date AS cohort_month,
    row_number() OVER (
        PARTITION BY date_trunc('month', created_at)
        ORDER BY created_at
    ) AS signup_number
FROM customers;
