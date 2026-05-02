CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE SCHEMA IF NOT EXISTS backup_test;

CREATE TABLE IF NOT EXISTS backup_test.jobs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  source_db TEXT NOT NULL,
  cron TEXT NOT NULL,
  target_uri TEXT NOT NULL,
  enabled BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS backup_test.events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  job_id UUID NOT NULL REFERENCES backup_test.jobs(id),
  status TEXT NOT NULL,
  message TEXT,
  started_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  finished_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS backup_test_events_job_id_idx
  ON backup_test.events(job_id);

INSERT INTO backup_test.jobs (id, source_db, cron, target_uri, enabled, created_at, updated_at)
VALUES
  (gen_random_uuid(), 'postgres-test-1', '0 */6 * * *', 's3://backups/postgres-test-1', TRUE, now(), now()),
  (gen_random_uuid(), 'postgres-test-2', '0 */12 * * *', 's3://backups/postgres-test-2', TRUE, now(), now()),
  (gen_random_uuid(), 'postgres-test-3', '0 */24 * * *', 's3://backups/postgres-test-3', TRUE, now(), now()),
  (gen_random_uuid(), 'postgres-test-4', '0 3 * * *', 's3://backups/postgres-test-4', TRUE, now(), now());

INSERT INTO backup_test.events (id, job_id, status, message, started_at, finished_at, created_at)
SELECT gen_random_uuid(), j.id, 'SUCCESS', 'initial seed event', now() - interval '2 hours', now() - interval '1 hour', now() - interval '1 hour'
FROM backup_test.jobs j
UNION ALL
SELECT gen_random_uuid(), j.id, 'FAILED', 'checksum mismatch', now() - interval '6 hours', now() - interval '5 hours', now() - interval '5 hours'
FROM backup_test.jobs j
UNION ALL
SELECT gen_random_uuid(), j.id, 'SUCCESS', 'incremental backup', now() - interval '12 hours', now() - interval '11 hours', now() - interval '11 hours'
FROM backup_test.jobs j;
