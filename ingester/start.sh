#!/bin/sh
set -e
: "${CLICKHOUSE_DSN:?CLICKHOUSE_DSN must be set}"
: "${SIGNOZ_OPAMP_ENDPOINT:?SIGNOZ_OPAMP_ENDPOINT must be set}"
: "${INGESTION_KEY:?INGESTION_KEY must be set}"
export SIGNOZ_OTEL_COLLECTOR_CLICKHOUSE_DSN="$CLICKHOUSE_DSN"
export SIGNOZ_OTEL_COLLECTOR_TIMEOUT="${SIGNOZ_OTEL_COLLECTOR_TIMEOUT:-10m}"

echo "Waiting for ClickHouse and applying SigNoz schema migrations..."
/signoz-otel-collector migrate ready
/signoz-otel-collector migrate bootstrap
/signoz-otel-collector migrate sync up
# Async migrations can take a while on big datasets; run them alongside the collector
/signoz-otel-collector migrate async up &

printf 'server_endpoint: %s\n' "$SIGNOZ_OPAMP_ENDPOINT" > /var/tmp/opamp-config.yaml
exec /signoz-otel-collector \
  --config=/etc/otel-collector-config.yaml \
  --manager-config=/var/tmp/opamp-config.yaml \
  --copy-path=/var/tmp/collector-config.yaml
