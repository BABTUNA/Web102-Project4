from contextlib import contextmanager

from psycopg2.pool import ThreadedConnectionPool


def init_database(app):
    pool = ThreadedConnectionPool(
        app.config['DATABASE_POOL_MIN'],
        app.config['DATABASE_POOL_MAX'],
        app.config['DATABASE_URL'],
    )
    app.extensions['database_pool'] = pool


@contextmanager
def connection_from(app):
    pool = app.extensions['database_pool']
    connection = pool.getconn()
    try:
        yield connection
    finally:
        pool.putconn(connection)
