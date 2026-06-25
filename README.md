# clockify-camille

Clone personnel de Clockify pour `clockify.camilleaubert.com`.

## Stack

- Backend: Laravel 11 (API)
- Frontend: React + Vite + TypeScript + Tailwind
- DB: PostgreSQL
- Dev: Docker Compose (Nginx, PHP-FPM, Postgres, Node)

## Démarrage rapide

```bash
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
docker compose -f infra/docker-compose.yml up -d --build
docker compose -f infra/docker-compose.yml exec php composer install
docker compose -f infra/docker-compose.yml exec php php artisan key:generate
docker compose -f infra/docker-compose.yml exec php php artisan migrate
docker compose -f infra/docker-compose.yml exec node npm install --prefix /app
docker compose -f infra/docker-compose.yml exec node npm run dev --prefix /app
```

## URLs

- API Laravel: http://localhost:8080
- Frontend Vite: http://localhost:5173

## Roadmap MVP

- [ ] Auth utilisateur
- [ ] Import Clockify API (initial)
- [ ] Sync incrémental (cron/queue)
- [ ] Timer start/stop
- [ ] Rapports journaliers/hebdo