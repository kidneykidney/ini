# ==============================================
# INVENTORY SYSTEM SETUP SCRIPT (PowerShell)
# Generates secure .env file for new installations
# ==============================================

Write-Host "🚀 Setting up Inventory Management System..." -ForegroundColor Green
Write-Host ""

# Check if .env already exists
if (Test-Path .env) {
    Write-Host "⚠️  .env file already exists!" -ForegroundColor Yellow
    $overwrite = Read-Host "Do you want to overwrite it? (y/N)"
    if ($overwrite -ne "y" -and $overwrite -ne "Y") {
        Write-Host "Setup cancelled." -ForegroundColor Red
        exit 1
    }
}

# Function to generate random password
function Get-RandomPassword {
    param([int]$Length = 25)
    $chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    $password = ""
    for ($i = 0; $i -lt $Length; $i++) {
        $password += $chars[(Get-Random -Maximum $chars.Length)]
    }
    return $password
}

# Generate secure random passwords
$POSTGRES_PASSWORD = Get-RandomPassword -Length 25
$JWT_SECRET = Get-RandomPassword -Length 50
$ADMIN_PASSWORD = Get-RandomPassword -Length 12

Write-Host "🔐 Generating secure credentials..." -ForegroundColor Cyan

# Get user input for customization
Write-Host ""
Write-Host "📝 Configuration Options:" -ForegroundColor Yellow
Write-Host ""

$ORG_NAME = Read-Host "Organization/Institution name (default: College)"
if ([string]::IsNullOrEmpty($ORG_NAME)) { $ORG_NAME = "College" }

$ADMIN_EMAIL = Read-Host "Admin email (default: admin@$($ORG_NAME.ToLower()).edu)"
if ([string]::IsNullOrEmpty($ADMIN_EMAIL)) { $ADMIN_EMAIL = "admin@$($ORG_NAME.ToLower()).edu" }

$FRONTEND_PORT = Read-Host "Frontend port (default: 5173)"
if ([string]::IsNullOrEmpty($FRONTEND_PORT)) { $FRONTEND_PORT = "5173" }

$BACKEND_PORT = Read-Host "Backend port (default: 8001)"
if ([string]::IsNullOrEmpty($BACKEND_PORT)) { $BACKEND_PORT = "8001" }

$DB_PORT = Read-Host "Database external port (default: 5433)"
if ([string]::IsNullOrEmpty($DB_PORT)) { $DB_PORT = "5433" }

# Create .env file content
$envContent = @"
# ==============================================
# INVENTORY MANAGEMENT SYSTEM CONFIGURATION
# Generated on: $(Get-Date)
# ==============================================

# ===============================
# FRONTEND CONFIGURATION
# ===============================
VITE_API_URL=http://localhost:$BACKEND_PORT
VITE_API_BASE_URL=http://localhost:$BACKEND_PORT
VITE_APP_NAME=$ORG_NAME Inventory Management System
VITE_APP_VERSION=1.0.0

# ===============================
# DATABASE CONFIGURATION
# ===============================
# PostgreSQL Database Settings
POSTGRES_HOST=postgres
POSTGRES_DB=inventory_management
POSTGRES_USER=postgres
POSTGRES_PASSWORD=$POSTGRES_PASSWORD
POSTGRES_PORT=5432

# External Database Port (for host access)
POSTGRES_EXTERNAL_PORT=$DB_PORT

# ===============================
# AUTHENTICATION & SECURITY
# ===============================
# JWT Configuration
JWT_SECRET_KEY=$JWT_SECRET
JWT_ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=60
REFRESH_TOKEN_EXPIRE_DAYS=7

# Admin User Configuration
ADMIN_USERNAME=admin
ADMIN_PASSWORD=$ADMIN_PASSWORD
ADMIN_EMAIL=$ADMIN_EMAIL

# ===============================
# APPLICATION CONFIGURATION
# ===============================
# CORS Origins (comma-separated)
CORS_ORIGINS=http://localhost:$FRONTEND_PORT,http://localhost:3001,http://127.0.0.1:$FRONTEND_PORT

# API Port Configuration
BACKEND_PORT=$BACKEND_PORT
FRONTEND_PORT=$FRONTEND_PORT

# Environment Type
NODE_ENV=development

# ===============================
# DOCKER CONFIGURATION
# ===============================
# Container Names
POSTGRES_CONTAINER_NAME=$($ORG_NAME.ToLower())_postgres
BACKEND_CONTAINER_NAME=$($ORG_NAME.ToLower())_backend
FRONTEND_CONTAINER_NAME=$($ORG_NAME.ToLower())_frontend

# ===============================
# DEVELOPMENT SETTINGS
# ===============================
# Enable hot reloading for frontend
CHOKIDAR_USEPOLLING=true

# Debug Settings
DEBUG=false
LOG_LEVEL=INFO
"@

# Write the .env file
$envContent | Out-File -FilePath ".env" -Encoding UTF8

Write-Host ""
Write-Host "✅ Configuration file created successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Your Configuration:" -ForegroundColor Cyan
Write-Host "   • Organization: $ORG_NAME" -ForegroundColor White
Write-Host "   • Frontend URL: http://localhost:$FRONTEND_PORT" -ForegroundColor White
Write-Host "   • Backend URL: http://localhost:$BACKEND_PORT" -ForegroundColor White
Write-Host "   • Database Port: $DB_PORT" -ForegroundColor White
Write-Host "   • Admin Email: $ADMIN_EMAIL" -ForegroundColor White
Write-Host ""
Write-Host "🔐 Security Credentials (SAVE THESE!):" -ForegroundColor Red
Write-Host "   • Admin Username: admin" -ForegroundColor Yellow
Write-Host "   • Admin Password: $ADMIN_PASSWORD" -ForegroundColor Yellow
Write-Host "   • Database Password: $POSTGRES_PASSWORD" -ForegroundColor Yellow
Write-Host ""
Write-Host "🚀 Next Steps:" -ForegroundColor Green
Write-Host "   1. Run: docker-compose up -d" -ForegroundColor White
Write-Host "   2. Access: http://localhost:$FRONTEND_PORT" -ForegroundColor White
Write-Host "   3. Login with admin credentials above" -ForegroundColor White
Write-Host ""
Write-Host "💾 Important: Save your admin password somewhere secure!" -ForegroundColor Red
Write-Host ""
