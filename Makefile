DC=docker compose -f infra/docker-compose.yml

up:
	$(DC) up -d --build

down:
	$(DC) down

logs:
	$(DC) logs -f

php:
	$(DC) exec php sh

node:
	$(DC) exec node sh

artisan:
	$(DC) exec php php artisan $(cmd)

migrate:
	$(DC) exec php php artisan migrate

npm-install:
	$(DC) exec node npm install --prefix /app

npm-dev:
	$(DC) exec node npm run dev --prefix /app
