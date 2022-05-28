# Ecommerce data model

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : ordered_as
    CATEGORIES ||--o{ PRODUCTS : groups
    PRODUCTS ||--|| INVENTORY : stocked_as
    CATEGORIES ||--o{ CATEGORIES : parent_of
```

Customers own orders, while order items preserve the price charged at purchase
time. Inventory is separated from product descriptions so stock adjustments do
not rewrite catalog data. Categories use an optional self-reference to support
a small hierarchy.

## Modeling exercises

1. Identify candidate and surrogate keys for each entity.
2. Mark relationships as required or optional.
3. Explain why order-item prices should not be read from the current product.
4. Decide whether deleting a product with order history should be allowed.
5. List facts that can be derived rather than stored.
