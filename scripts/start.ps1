# Start the SysMonitor observability stack
Set-Location $PSScriptRoot\..

Write-Host "Starting SysMonitor..." -ForegroundColor Cyan
docker compose up -d

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "SysMonitor is running." -ForegroundColor Green
    Write-Host "  Grafana:    http://localhost:3000  (admin / admin)"
    Write-Host "  Prometheus: http://localhost:9090"
    Write-Host "  Exporter:   http://localhost:9100/metrics"
} else {
    Write-Host "Failed to start. Is Docker Desktop running?" -ForegroundColor Red
    exit 1
}
