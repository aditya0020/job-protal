Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "Building backend microservices (TypeScript compilation)..." -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

$services = @("auth", "job", "payment", "user", "utils")

foreach ($service in $services) {
    Write-Host "`n[Service: $service] Compiling TypeScript..." -ForegroundColor Yellow
    Push-Location "services/$service"
    npm run build
    Pop-Location
    Write-Host "[Service: $service] Compiled successfully!" -ForegroundColor Green
}

Write-Host "`n=============================================" -ForegroundColor Cyan
Write-Host "All backend services built successfully!" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Cyan
