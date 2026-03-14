#!/usr/bin/env bash
set -euo pipefail

BOOTSTRAP="kafka:9092"

if [[ -z "${KAFKA_TOPICS:-}" ]]; then
  echo "KAFKA_TOPICS is empty; nothing to create."
  exit 0
fi

echo "Waiting for Kafka broker..."

for i in {1..30}; do
  if kafka-topics --bootstrap-server "$BOOTSTRAP" --list >/dev/null 2>&1; then
    echo "Kafka is ready"
    break
  fi

  echo "Waiting for Kafka... ($i/30)"
  sleep 2

  if [[ $i -eq 30 ]]; then
    echo "Kafka did not become ready in time."
    exit 1
  fi
done

IFS=',' read -ra TOPICS <<< "$KAFKA_TOPICS"

for topic in "${TOPICS[@]}"; do
  name="$(echo "$topic" | tr -d ' ')"

  if [[ -z "$name" ]]; then
    continue
  fi

  echo "Creating topic: $name"

  kafka-topics \
    --bootstrap-server "$BOOTSTRAP" \
    --create \
    --if-not-exists \
    --topic "$name" \
    --partitions 3 \
    --replication-factor 1

done

echo "Kafka topics:"
kafka-topics --bootstrap-server "$BOOTSTRAP" --list