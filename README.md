# dbshield-infra

Local infrastructure for the diploma project backup platform.

## Stack

- PostgreSQL 16
- pgAdmin
- Kafka + Zookeeper
- Kafka UI
- MinIO (S3-compatible object storage for backups)

## Configuration

Infrastructure runs from:

- `compose.yaml`
- `.env.example`

## Quick start

```bash
make up
```

## Makefile commands

```bash
make up                  # Start full stack
make down                # Stop full stack
make restart             # Recreate full stack
make reset               # Stop and remove all volumes (data loss)
make ps                  # Show running services
make logs                # Tail logs
make psql                # Open psql in postgres container
make kafka-topics        # List Kafka topics
make kafka-topics-create # Re-run Kafka topic init
make minio-up            # Start only MinIO + bucket init
make minio-down          # Stop MinIO services
make minio-logs          # Tail MinIO logs
make minio-init          # Run bucket init manually
```

## Endpoints

- Postgres: `localhost:5432`
- pgAdmin: `localhost:5050`
- Kafka: `localhost:9092`
- Zookeeper: `localhost:2181`
- Kafka UI: `localhost:8080`
- MinIO API: `localhost:9000`
- MinIO Console: `localhost:9001`

## MinIO

MinIO credentials and bucket are configured via `.env.example`:

- `MINIO_ROOT_USER`
- `MINIO_ROOT_PASSWORD`
- `MINIO_BUCKET`

Bucket is created automatically by `minio-init` service.
