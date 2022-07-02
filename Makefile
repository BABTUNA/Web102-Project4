.PHONY: test up down reset setup

test:
	pytest -q

up:
	docker compose up --build

down:
	docker compose down

reset:
	docker compose down --volumes

setup:
	docker compose --profile tools run --rm setup
