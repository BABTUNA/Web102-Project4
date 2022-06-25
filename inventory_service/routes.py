from flask import Blueprint, current_app, jsonify, request

from inventory_service.database import connection_from
from inventory_service.repository import InventoryRepository


api = Blueprint('api', __name__, url_prefix='/api')


def repository():
    return connection_from(current_app)


@api.get('/products')
def list_products():
    include_inactive = request.args.get('include_inactive') == 'true'
    with repository() as connection:
        products = InventoryRepository(connection).list_products(not include_inactive)
    return jsonify(products)


@api.get('/products/<int:product_id>')
def get_product(product_id):
    with repository() as connection:
        product = InventoryRepository(connection).get_product(product_id)
    if product is None:
        return jsonify(error='product not found'), 404
    return jsonify(product)


@api.post('/products/<int:product_id>/stock')
def adjust_stock(product_id):
    payload = request.get_json(silent=True) or {}
    if not isinstance(payload.get('amount'), int) or not payload.get('reason'):
        return jsonify(error='amount and reason are required'), 400
    with repository() as connection:
        quantity = InventoryRepository(connection).adjust_stock(
            product_id, payload['amount'], payload['reason']
        )
    return jsonify(product_id=product_id, quantity=quantity)


@api.post('/orders')
def create_order():
    payload = request.get_json(silent=True) or {}
    if not isinstance(payload.get('customer_id'), int) or not payload.get('items'):
        return jsonify(error='customer_id and items are required'), 400
    with repository() as connection:
        order_id = InventoryRepository(connection).create_order(
            payload['customer_id'], payload['items']
        )
    return jsonify(order_id=order_id), 201


@api.get('/reports/sales')
def sales_report():
    with repository() as connection:
        report = InventoryRepository(connection).sales_report()
    return jsonify(report)
