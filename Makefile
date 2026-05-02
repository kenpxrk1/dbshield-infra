DC ?= docker compose --env-file .env.example -f compose.yaml
POSTGRES_USER ?= dbshield
POSTGRES_DB ?= dbshield

.PHONY: up down restart logs ps reset psql kafka-topics kafka-topics-create \
	minio-up minio-down minio-logs minio-init

up:
	$(DC) up -d

down:
	$(DC) down

restart:
	$(DC) down
	$(DC) up -d

logs:
	$(DC) logs -f --tail=100

ps:
	$(DC) ps

reset:
	$(DC) down -v

psql:
	$(DC) exec postgres psql -U $(POSTGRES_USER) -d $(POSTGRES_DB)

kafka-topics:
	$(DC) exec kafka kafka-topics --bootstrap-server kafka:9092 --list

kafka-topics-create:
	$(DC) run --rm kafka-init

minio-up:
	$(DC) up -d minio minio-init

minio-down:
	$(DC) stop minio minio-init

minio-logs:
	$(DC) logs -f --tail=100 minio

minio-init:
	$(DC) run --rm minio-init
