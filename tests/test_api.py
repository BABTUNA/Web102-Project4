from contextlib import contextmanager

import pytest

from inventory_service import create_app
from inventory_service import routes


class FakeRepository:
    def __init__(self, connection):
        self.connection = connection

    def list_products(self, active_only=True):
        return [
            {
                'product_id': 1,
                'sku': 'KEY-001',
                'name': 'Compact Keyboard',
                'price': '59.00',
                'quantity': 25,
            }
        ]

    def get_product(self, product_id):
        if product_id != 1:
            return None
        return self.list_products()[0]


@contextmanager
def fake_connection():
    yield object()


@pytest.fixture
def client(monkeypatch):
    monkeypatch.setattr(routes, 'repository', fake_connection)
    monkeypatch.setattr(routes, 'InventoryRepository', FakeRepository)
    app = create_app({'TESTING': True, 'SKIP_DATABASE': True})
    return app.test_client()


def test_health_endpoint(client):
    response = client.get('/health')
    assert response.status_code == 200
    assert response.get_json()['status'] == 'ok'


def test_lists_products(client):
    response = client.get('/api/products')
    assert response.status_code == 200
    assert response.get_json()[0]['sku'] == 'KEY-001'


def test_missing_product_returns_404(client):
    response = client.get('/api/products/999')
    assert response.status_code == 404
    assert response.get_json() == {'error': 'product not found'}


@pytest.mark.parametrize(
    'payload',
    [{}, {'amount': 'five', 'reason': 'delivery'}, {'amount': 5}],
)
def test_stock_adjustment_validates_payload(client, payload):
    response = client.post('/api/products/1/stock', json=payload)
    assert response.status_code == 400


def test_order_requires_customer_and_items(client):
    response = client.post('/api/orders', json={'customer_id': 1})
    assert response.status_code == 400
