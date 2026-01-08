.PHONY: up down logs shell rebuild clean

up:
	docker compose up --build

down:
	docker compose down --remove-orphans

logs:
	docker compose logs -f ebpf

shell:
	docker compose exec ebpf bash

rebuild:
	docker compose build --no-cache

clean:
	docker compose down --remove-orphans --volumes
