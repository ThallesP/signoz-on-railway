# SigNoz on Railway

Build files for the SigNoz Railway template: SigNoz, its OpenTelemetry Collector, and ClickHouse with an embedded Keeper, all on Railway.

| Folder | Railway service | What it adds on top of the upstream image |
| --- | --- | --- |
| `clickhouse/` | ClickHouse | SigNoz's single-node ClickHouse config (from SigNoz Foundry), embedded ClickHouse Keeper, the `histogramQuantile` function, and a password from `CLICKHOUSE_PASSWORD` |
| `ingester/` | Ingester | Runs the SigNoz schema migrations on boot. Public OTLP/HTTP on 4318 behind `INGESTION_KEY`, and private OTLP gRPC on 4317 and HTTP on 4319 |

The SigNoz app itself uses the official `signoz/signoz` image with no changes.

## Versions

- SigNoz `v0.157.2`
- SigNoz OTel Collector `v0.144.20`
- ClickHouse `25.12.5`

## License

MIT for the files in this repository. SigNoz, ClickHouse and the collector keep their own licenses.
