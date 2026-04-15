.RECIPEPREFIX := >

.PHONY: up down logs tree format lint

up:
>docker compose --env-file .env.example -f infra/local/docker-compose.yml up --build -d

down:
>docker compose --env-file .env.example -f infra/local/docker-compose.yml down

logs:
>docker compose --env-file .env.example -f infra/local/docker-compose.yml logs -f

tree:
>./scripts/tree.sh

format:
>ruff format .

lint:
>ruff check .
