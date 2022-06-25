from psycopg2.extras import RealDictCursor


class InventoryRepository:
    def __init__(self, connection):
        self.connection = connection

    def list_products(self, active_only=True):
        query = '''
            SELECT p.product_id, p.sku, p.name, p.price, p.active, i.quantity
            FROM products AS p
            JOIN inventory AS i ON i.product_id = p.product_id
            WHERE (%s = false OR p.active = true)
            ORDER BY p.name
        '''
        with self.connection.cursor(cursor_factory=RealDictCursor) as cursor:
            cursor.execute(query, (active_only,))
            return cursor.fetchall()

    def get_product(self, product_id):
        with self.connection.cursor(cursor_factory=RealDictCursor) as cursor:
            cursor.execute(
                '''SELECT p.product_id, p.sku, p.name, p.price, i.quantity
                   FROM products p JOIN inventory i USING (product_id)
                   WHERE p.product_id = %s''',
                (product_id,),
            )
            return cursor.fetchone()

    def adjust_stock(self, product_id, amount, reason):
        with self.connection.cursor() as cursor:
            cursor.execute(
                'SELECT adjust_inventory(%s, %s, %s)',
                (product_id, amount, reason),
            )
            quantity = cursor.fetchone()[0]
        self.connection.commit()
        return quantity

    def sales_report(self):
        with self.connection.cursor(cursor_factory=RealDictCursor) as cursor:
            cursor.execute('SELECT * FROM product_sales_summary ORDER BY revenue DESC')
            return cursor.fetchall()

    def create_order(self, customer_id, items):
        try:
            with self.connection.cursor() as cursor:
                cursor.execute(
                    'INSERT INTO customer_orders (customer_id) VALUES (%s) RETURNING order_id',
                    (customer_id,),
                )
                order_id = cursor.fetchone()[0]
                for item in items:
                    cursor.execute(
                        '''INSERT INTO order_items (order_id, product_id, quantity, unit_price)
                           SELECT %s, product_id, %s, price FROM products WHERE product_id = %s''',
                        (order_id, item['quantity'], item['product_id']),
                    )
            self.connection.commit()
            return order_id
        except Exception:
            self.connection.rollback()
            raise
