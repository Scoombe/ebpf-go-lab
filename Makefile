.PHONY: up down logs shell rebuild clean

# Build and run the eBPF lab container
up:
	docker compose up --build

# Stop the container
down:
	docker compose down --remove-orphans

# Follow container logs (Ctrl+C to stop viewing)
logs:
	docker compose logs -f ebpf

# Open shell in running container for debugging
shell:
	docker compose exec ebpf bash

# Rebuild from scratch (clears Docker cache)
rebuild:
	docker compose build --no-cache

# Clean up all containers and volumes
clean:
	docker compose down --remove-orphans --volumes
