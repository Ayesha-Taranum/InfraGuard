#!/usr/bin/env bash
# Start the SysMonitor observability stack
set -euo pipefail

cd "$(dirname "$0")/.."

echo "Starting SysMonitor..."
docker compose up -d

echo ""
echo "SysMonitor is running."
echo "  Grafana:    http://localhost:3000  (admin / admin)"
echo "  Prometheus: http://localhost:9090"
echo "  Exporter:   http://localhost:9100/metrics"
