Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "Starting HireHeaven Job Portal..." -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

# 1. Start Docker Kafka if Docker is available
if (Get-Command docker -ErrorAction SilentlyContinue) {
    Write-Host "Docker found! Starting Apache Kafka via Docker..." -ForegroundColor Yellow
    docker compose up -d
} else {
    Write-Host "Docker not found. Skipping Kafka startup (Backend services will run without mail notifications)." -ForegroundColor Gray
}

# 2. Start each backend service in a new window
$services = @(
    @{ name = "auth"; port = 5000 },
    @{ name = "utils"; port = 5001 },
    @{ name = "user"; port = 5002 },
    @{ name = "job"; port = 5003 },
    @{ name = "payment"; port = 5004 }
)

foreach ($service in $services) {
    $name = $service.name
    $port = $service.port
    Write-Host "Launching Service: $name on port $port..." -ForegroundColor Yellow
    Start-Process powershell -ArgumentList "-NoExit -Command `"title Service: $name; cd services/$name; npm run start`""
}

# 3. Start frontend
Write-Host "Launching Frontend on http://localhost:3000..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit -Command `"title Frontend; cd frontend; npm run dev`""

Write-Host "`n=============================================" -ForegroundColor Cyan
Write-Host "All systems launched!" -ForegroundColor Green
Write-Host "Check the newly opened PowerShell windows for service logs." -ForegroundColor Green
Write-Host "Frontend: http://localhost:3000" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Cyan
