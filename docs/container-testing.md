# Container integration workflow

`tests/container/test_stack.sh` builds the image, starts the stack, initializes
PostgreSQL, and reaches the API through Nginx. It changes stock, restarts the
application, and confirms that database-backed data remains available. The
last step restarts PostgreSQL to exercise service recovery.

The script keeps named volumes so the persistence assertion is meaningful. Use
`make reset` separately when a completely empty lab environment is required.
