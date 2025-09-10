#!/usr/bin/env pwsh
# INI Inventory Management System - One-Click Setup
# Usage: .\EASY-START.ps1

Write-Host "🚀 INI Inventory Management System - Easy Setup" -ForegroundColor Green
Write-Host "================================================" -ForegroundColor Green

# Step 1: Create required directories
Write-Host "📁 Creating required directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path "sample_invoices" | Out-Null
New-Item -ItemType Directory -Force -Path "backend\uploads" | Out-Null
Write-Host "✅ Directories created" -ForegroundColor Green

# Step 2: Add placeholder files
Write-Host "📝 Adding placeholder files..." -ForegroundColor Yellow
"# Sample invoices directory for OCR processing" | Out-File -FilePath "sample_invoices\README.md" -Encoding UTF8
"# Uploads directory for file storage" | Out-File -FilePath "backend\uploads\README.md" -Encoding UTF8
Write-Host "✅ Placeholder files added" -ForegroundColor Green

# Step 3: Clean up any existing containers
Write-Host "🧹 Cleaning up existing containers..." -ForegroundColor Yellow
docker-compose down --remove-orphans 2>$null
Write-Host "✅ Cleanup complete" -ForegroundColor Green

# Step 4: Start the system
Write-Host "🚀 Starting INI Inventory System..." -ForegroundColor Yellow
docker-compose up -d

# Step 5: Wait for services to start
Write-Host "⏳ Waiting for services to initialize (30 seconds)..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

# Step 6: Health check
Write-Host "🏥 Checking system health..." -ForegroundColor Yellow
try {
    $health = Invoke-RestMethod "http://localhost:8001/health" -TimeoutSec 10
    $frontend = Invoke-WebRequest "http://localhost:5173" -UseBasicParsing -TimeoutSec 10
    
    Write-Host ""
    Write-Host "🎉 SUCCESS! System is running!" -ForegroundColor Green
    Write-Host "================================" -ForegroundColor Green
    Write-Host "✅ Backend Status: $($health.status)" -ForegroundColor Green
    Write-Host "✅ Frontend Status: HTTP $($frontend.StatusCode)" -ForegroundColor Green
    Write-Host ""
    Write-Host "🌐 Access your application:" -ForegroundColor Cyan
    Write-Host "   Frontend: http://localhost:5173" -ForegroundColor White
    Write-Host "   Backend:  http://localhost:8001" -ForegroundColor White
    Write-Host "   API Docs: http://localhost:8001/docs" -ForegroundColor White
    Write-Host ""
    Write-Host "🔐 Login Credentials:" -ForegroundColor Cyan
    Write-Host "   Username: admin" -ForegroundColor White
    Write-Host "   Password: password123" -ForegroundColor White
    Write-Host ""
    Write-Host "🎯 Your inventory management system is ready!" -ForegroundColor Green
    
} catch {
    Write-Host ""
    Write-Host "⚠️  System is still starting up..." -ForegroundColor Yellow
    Write-Host "   Please wait 1-2 minutes and check:" -ForegroundColor Yellow
    Write-Host "   http://localhost:5173" -ForegroundColor White
    Write-Host ""
    Write-Host "   To check status: docker-compose ps" -ForegroundColor White
    Write-Host "   To view logs: docker-compose logs" -ForegroundColor White
}

Write-Host ""
Write-Host "📋 Container Status:" -ForegroundColor Cyan
docker-compose ps

Write-Host ""
Write-Host "🛑 To stop the system later: docker-compose down" -ForegroundColor Red
