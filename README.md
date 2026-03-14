# dbshield-infra

A clean, local infrastructure stack for the diploma project: an automatic database backup system. This repository provides PostgreSQL schemas, Kafka with pre-created topics, and a friendly developer experience via Docker Compose and Make.

## Requirements

Install these once:

- Docker Desktop (includes Docker Engine)
- Docker Compose v2 (bundled with Docker Desktop)
- GNU Make (optional but recommended)

## Quick start

```bash
cp .env.example .env
make up
```

No `make`? Use Docker Compose directly:

```bash
docker compose up -d
```

Kafka UI will be available at `http://localhost:8080` by default.

## Makefile commands

```bash
make up                 # Start the stack in the background
make down               # Stop the stack
make restart            # Recreate containers
make reset              # Stop and remove volumes (data loss)
make ps                 # Show running services
make logs               # Tail logs
make psql               # Open psql inside the Postgres container
make kafka-topics       # List topics
make kafka-topics-create# Recreate topics from KAFKA_TOPICS
```

## Services and ports

- Postgres: `localhost:5432`
- Kafka: `localhost:9092`
- Kafka UI: `localhost:8080`
- Zookeeper: `localhost:2181`

## Configuration

All configuration lives in `.env`. Defaults are in `.env.example`.

Key variables:

- `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB`, `POSTGRES_PORT`
- `KAFKA_PORT`, `KAFKA_ZOOKEEPER_PORT`, `KAFKA_UI_PORT`
- `KAFKA_TOPICS` (comma-separated list)

## Database schema

SQL files in `services/postgres/initdb` are executed on the first startup. Add or modify SQL files to evolve schemas or seed data.

## Kafka topics

Topics are created automatically when the stack starts. To re-run topic creation after changes to `KAFKA_TOPICS`:

```bash
make kafka-topics-create
```

## Troubleshooting

- Ports already in use: change the port values in `.env`.
- Clean reset: `make reset` removes data volumes and re-initializes everything.
