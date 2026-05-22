# QueryGuard

Natural Language to SQL service with multi-layer safety.

## TECH

FASTAPI . PostgreSQL . SQLAlchemy . Docker . Python 3.11+

## Status

Connection of Database with the app is successfully used docker PostgreSQL

## Local Setup

\`\`\`bash
docker compose up -d
python -m venv .venv && .venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8080
\`\`\`

## Endpoints(DAY 1)
-  `GET /health` - liveness
-  `GET /db/ping` - DB connectivity Check
-  `GET /schema` - introspect Postgres schema
