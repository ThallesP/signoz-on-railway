# SigNoz OTel Collector for Railway: runs the ClickHouse schema migrations, then receives telemetry
FROM signoz/signoz-otel-collector:v0.144.20
COPY config.yaml /etc/otel-collector-config.yaml
COPY start.sh /start.sh
ENTRYPOINT ["/bin/sh", "/start.sh"]
