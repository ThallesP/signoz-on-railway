# ClickHouse for SigNoz on Railway: single node with embedded ClickHouse Keeper
FROM clickhouse/clickhouse-server:25.12.5

ARG HISTOGRAM_QUANTILE_VERSION=v0.0.1
RUN set -eux; \
    arch="$(uname -m | sed s/aarch64/arm64/ | sed s/x86_64/amd64/)"; \
    mkdir -p /opt/signoz/user_scripts; \
    cd /tmp; \
    wget -q -O hq.tar.gz "https://github.com/SigNoz/signoz/releases/download/histogram-quantile%2F${HISTOGRAM_QUANTILE_VERSION}/histogram-quantile_linux_${arch}.tar.gz"; \
    tar -xzf hq.tar.gz; \
    mv histogram-quantile /opt/signoz/user_scripts/histogramQuantile; \
    chmod +x /opt/signoz/user_scripts/histogramQuantile; \
    rm -f hq.tar.gz

COPY signoz.yaml /etc/clickhouse-server/signoz.yaml
COPY functions.yaml /etc/clickhouse-server/functions.yaml

ENV CLICKHOUSE_CONFIG=/etc/clickhouse-server/signoz.yaml \
    CLICKHOUSE_SKIP_USER_SETUP=1
