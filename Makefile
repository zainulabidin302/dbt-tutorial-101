.PHONY: help setup up down restart seed run test clean

help:
	@echo "Available commands:"
	@echo "  make setup     - Create Python virtual environment and install dbt"
	@echo "  make up        - Start PostgreSQL and pgAdmin"
	@echo "  make down      - Stop all services"
	@echo "  make restart   - Restart all services"
	@echo "  make seed      - Load seed data"
	@echo "  make run       - Run dbt models"
	@echo "  make test      - Run dbt tests"
	@echo "  make clean     - Clean dbt artifacts"

setup:
	@chmod +x setup.sh
	@./setup.sh

up:
	docker compose up -d
	@echo ""
	@echo "✅ PostgreSQL running on localhost:5432"
	@echo "✅ pgAdmin running on http://localhost:8080"
	@echo ""
	@echo "Don't forget to activate your virtual environment:"
	@echo "  source venv/bin/activate"

down:
	docker compose down

restart:
	docker compose restart

seed:
	@if [ ! -d "venv" ]; then echo "❌ Run 'make setup' first!"; exit 1; fi
	@. venv/bin/activate && dbt seed

run:
	@if [ ! -d "venv" ]; then echo "❌ Run 'make setup' first!"; exit 1; fi
	@. venv/bin/activate && dbt run

test:
	@if [ ! -d "venv" ]; then echo "❌ Run 'make setup' first!"; exit 1; fi
	@. venv/bin/activate && dbt test

clean:
	@if [ ! -d "venv" ]; then echo "❌ Run 'make setup' first!"; exit 1; fi
	@. venv/bin/activate && dbt clean
	rm -rf target/ dbt_packages/ logs/
