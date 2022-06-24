from flask import Flask, jsonify

from inventory_service.config import Config
from inventory_service.database import init_database


def create_app(test_config=None):
    app = Flask(__name__)
    app.config.from_object(Config)
    if test_config:
        app.config.update(test_config)

    if not app.config.get('SKIP_DATABASE'):
        init_database(app)

    @app.get('/health')
    def health():
        return jsonify(status='ok', service='inventory-api')

    return app
