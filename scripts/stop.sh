#!/usr/bin/env bash
# Stop the SysMonitor observability stack
set -euo pipefail

cd "$(dirname "$0")/.."

echo "Stopping SysMonitor..."
docker compose down

echo "SysMonitor stopped."
