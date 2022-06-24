import os


class Config:
    DATABASE_URL = os.environ.get(
        'DATABASE_URL',
        'postgresql://inventory:inventory@localhost:5432/inventory',
    )
    DATABASE_POOL_MIN = int(os.environ.get('DATABASE_POOL_MIN', '1'))
    DATABASE_POOL_MAX = int(os.environ.get('DATABASE_POOL_MAX', '5'))
    JSON_SORT_KEYS = False
