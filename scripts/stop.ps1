# Stop the SysMonitor observability stack
Set-Location $PSScriptRoot\..

Write-Host "Stopping SysMonitor..." -ForegroundColor Cyan
docker compose down

if ($LASTEXITCODE -eq 0) {
    Write-Host "SysMonitor stopped." -ForegroundColor Green
} else {
    Write-Host "Failed to stop containers." -ForegroundColor Red
    exit 1
}
