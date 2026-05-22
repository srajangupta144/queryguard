# QueryGuard

## Day 1 - 21 MAY 2026

What I built:

- Established a complete database connection between the application and PostgreSQL.
- Implemented multiple status-check endpoints, including:
    - health
    - db_ping
    - schema

Biggest challenge:

- Troubleshooting PostgreSQL connectivity issues caused by a conflict between the locally running PostgreSQL instance and the Dockerized PostgreSQL container, which led to repeated authentication and database connection errors.
