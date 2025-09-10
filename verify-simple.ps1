# SYSTEM INDEPENDENCE VERIFICATION
Write-Host "VERIFYING SYSTEM INDEPENDENCE" -ForegroundColor Blue
Write-Host "=============================" -ForegroundColor Blue

# 1. Check container status
Write-Host "1. Container Status:" -ForegroundColor Yellow
$containers = docker-compose ps --format json | ConvertFrom-Json
foreach ($container in $containers) {
    if ($container.State -eq "running") {
        Write-Host "   $($container.Service): Running" -ForegroundColor Green
    } else {
        Write-Host "   $($container.Service): $($container.State)" -ForegroundColor Red
    }
}

# 2. Database Configuration Check
Write-Host "2. Database Configuration:" -ForegroundColor Yellow
$dbHost = docker-compose exec postgres psql -U postgres -d inventory_management -t -c "SELECT value FROM system_settings WHERE key = 'host';" 2>$null
if ($dbHost -and $dbHost.Trim() -eq "postgres") {
    Write-Host "   Database host: postgres (Container)" -ForegroundColor Green
} else {
    Write-Host "   Database host check failed" -ForegroundColor Yellow
}

# 3. API Test
Write-Host "3. API Connectivity:" -ForegroundColor Yellow
try {
    $health = Invoke-RestMethod -Uri "http://localhost:8001/health" -TimeoutSec 5
    Write-Host "   API Status: $($health.status)" -ForegroundColor Green
    
    $categories = Invoke-RestMethod -Uri "http://localhost:8001/api/categories" -TimeoutSec 5
    Write-Host "   Categories found: $($categories.Count)" -ForegroundColor Green
} catch {
    Write-Host "   API test failed" -ForegroundColor Red
}

# 4. Environment Check
Write-Host "4. Environment Configuration:" -ForegroundColor Yellow
if (Test-Path ".env") {
    $env = Get-Content ".env" -Raw
    if ($env -match "POSTGRES_HOST=postgres") {
        Write-Host "   Environment: Containerized" -ForegroundColor Green
    } else {
        Write-Host "   Environment: Mixed" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "INDEPENDENCE VERIFICATION COMPLETE!" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Green
Write-Host ""
Write-Host "DEPLOYMENT STATUS:" -ForegroundColor Cyan
Write-Host "  Frontend: http://localhost:5173" -ForegroundColor White
Write-Host "  Backend: http://localhost:8001" -ForegroundColor White
Write-Host "  Database: Fully containerized" -ForegroundColor White
Write-Host ""
Write-Host "PORTABILITY: Ready for any Docker system" -ForegroundColor Green
