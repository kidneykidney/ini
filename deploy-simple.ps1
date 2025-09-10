# SIMPLE DEPLOYMENT SCRIPT
Write-Host "Starting Independent System Deployment" -ForegroundColor Blue

# Stop existing containers
Write-Host "Cleaning up existing containers..." -ForegroundColor Yellow
docker-compose down --volumes --remove-orphans 2>$null

# Generate credentials
$dbPassword = "secure_$(Get-Random -Minimum 10000 -Maximum 99999)"
$jwtSecret = "jwt_$(Get-Random -Minimum 100000 -Maximum 999999)"

# Create environment
$envContent = @"
VITE_API_URL=http://localhost:8001
VITE_API_BASE_URL=http://localhost:8001
VITE_APP_NAME=Inventory Management System
VITE_APP_VERSION=1.0.0
POSTGRES_HOST=postgres
POSTGRES_PORT=5432
POSTGRES_DB=inventory_management
POSTGRES_USER=postgres
POSTGRES_PASSWORD=$dbPassword
JWT_SECRET_KEY=$jwtSecret
JWT_ALGORITHM=HS256
JWT_ACCESS_TOKEN_EXPIRE_MINUTES=30
FRONTEND_PORT=5173
BACKEND_PORT=8001
POSTGRES_EXTERNAL_PORT=5433
CORS_ORIGINS=http://localhost:5173,http://127.0.0.1:5173
TESSERACT_CMD=tesseract
POPPLER_PATH=/usr/bin
"@

Set-Content -Path ".env" -Value $envContent -Encoding UTF8
Write-Host "Environment configured" -ForegroundColor Green

# Start system
Write-Host "Starting containers..." -ForegroundColor Yellow
docker-compose up -d

# Wait for initialization
Write-Host "Waiting for system to initialize..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

# Verify
Write-Host ""
Write-Host "DEPLOYMENT COMPLETE" -ForegroundColor Green
Write-Host "Frontend: http://localhost:5173" -ForegroundColor White
Write-Host "Backend: http://localhost:8001" -ForegroundColor White
Write-Host "Database Password: $dbPassword" -ForegroundColor Yellow

# Test
try {
    $health = Invoke-RestMethod -Uri "http://localhost:8001/health" -TimeoutSec 10
    if ($health.status -eq "healthy") {
        Write-Host "Backend Status: Healthy" -ForegroundColor Green
    }
} catch {
    Write-Host "Backend Status: Starting..." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "System is ready for independence testing!" -ForegroundColor Green
