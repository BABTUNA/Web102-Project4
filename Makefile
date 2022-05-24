.PHONY: test up down reset

test:
	pytest -q

up:
	docker compose up --build

down:
	docker compose down

reset:
	docker compose down --volumes
