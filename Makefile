.PHONY: help up down restart seed run test clean

help:
	@echo "Available commands:"
	@echo "  make up        - Start all services"
	@echo "  make down      - Stop all services"
	@echo "  make restart   - Restart all services"
	@echo "  make seed      - Load seed data"
	@echo "  make run       - Run dbt models"
	@echo "  make test      - Run dbt tests"
	@echo "  make clean     - Clean dbt artifacts"

up:
	docker compose up -d

down:
	docker compose down

restart:
	docker compose restart

seed:
	docker exec -it dbt_core dbt seed

run:
	docker exec -it dbt_core dbt run

test:
	docker exec -it dbt_core dbt test

clean:
	docker exec -it dbt_core dbt clean
	rm -rf target/ dbt_packages/ logs/
