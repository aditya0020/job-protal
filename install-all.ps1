Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "Installing dependencies for HireHeaven Job Portal..." -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

$services = @("auth", "job", "payment", "user", "utils")

foreach ($service in $services) {
    Write-Host "`n[Service: $service] Installing dependencies..." -ForegroundColor Yellow
    Push-Location "services/$service"
    npm install
    Pop-Location
    Write-Host "[Service: $service] Done!" -ForegroundColor Green
}

Write-Host "`n[Frontend] Installing dependencies..." -ForegroundColor Yellow
Push-Location "frontend"
npm install
Pop-Location
Write-Host "[Frontend] Done!" -ForegroundColor Green

Write-Host "`n=============================================" -ForegroundColor Cyan
Write-Host "All dependencies installed successfully!" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Cyan
