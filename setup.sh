#!/bin/bash

# ==============================================
# INVENTORY SYSTEM SETUP SCRIPT
# Generates secure .env file for new installations
# ==============================================

echo "🚀 Setting up Inventory Management System..."
echo ""

# Check if .env already exists
if [ -f .env ]; then
    echo "⚠️  .env file already exists!"
    read -p "Do you want to overwrite it? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Setup cancelled."
        exit 1
    fi
fi

# Generate secure random passwords
POSTGRES_PASSWORD=$(openssl rand -base64 32 | tr -d "=+/" | cut -c1-25)
JWT_SECRET=$(openssl rand -base64 64 | tr -d "=+/" | cut -c1-50)
ADMIN_PASSWORD=$(openssl rand -base64 16 | tr -d "=+/" | cut -c1-12)

echo "🔐 Generating secure credentials..."

# Get user input for customization
echo ""
echo "📝 Configuration Options:"
echo ""

read -p "Organization/Institution name (default: College): " ORG_NAME
ORG_NAME=${ORG_NAME:-College}

read -p "Admin email (default: admin@${ORG_NAME,,}.edu): " ADMIN_EMAIL
ADMIN_EMAIL=${ADMIN_EMAIL:-admin@${ORG_NAME,,}.edu}

read -p "Frontend port (default: 5173): " FRONTEND_PORT
FRONTEND_PORT=${FRONTEND_PORT:-5173}

read -p "Backend port (default: 8001): " BACKEND_PORT
BACKEND_PORT=${BACKEND_PORT:-8001}

read -p "Database external port (default: 5433): " DB_PORT
DB_PORT=${DB_PORT:-5433}

# Create .env file
cat > .env << EOF
# ==============================================
# INVENTORY MANAGEMENT SYSTEM CONFIGURATION
# Generated on: $(date)
# ==============================================

# ===============================
# FRONTEND CONFIGURATION
# ===============================
VITE_API_URL=http://localhost:${BACKEND_PORT}
VITE_API_BASE_URL=http://localhost:${BACKEND_PORT}
VITE_APP_NAME=${ORG_NAME} Inventory Management System
VITE_APP_VERSION=1.0.0

# ===============================
# DATABASE CONFIGURATION
# ===============================
# PostgreSQL Database Settings
POSTGRES_HOST=postgres
POSTGRES_DB=inventory_management
POSTGRES_USER=postgres
POSTGRES_PASSWORD=${POSTGRES_PASSWORD}
POSTGRES_PORT=5432

# External Database Port (for host access)
POSTGRES_EXTERNAL_PORT=${DB_PORT}

# ===============================
# AUTHENTICATION & SECURITY
# ===============================
# JWT Configuration
JWT_SECRET_KEY=${JWT_SECRET}
JWT_ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=60
REFRESH_TOKEN_EXPIRE_DAYS=7

# Admin User Configuration
ADMIN_USERNAME=admin
ADMIN_PASSWORD=${ADMIN_PASSWORD}
ADMIN_EMAIL=${ADMIN_EMAIL}

# ===============================
# APPLICATION CONFIGURATION
# ===============================
# CORS Origins (comma-separated)
CORS_ORIGINS=http://localhost:${FRONTEND_PORT},http://localhost:3001,http://127.0.0.1:${FRONTEND_PORT}

# API Port Configuration
BACKEND_PORT=${BACKEND_PORT}
FRONTEND_PORT=${FRONTEND_PORT}

# Environment Type
NODE_ENV=development

# ===============================
# DOCKER CONFIGURATION
# ===============================
# Container Names
POSTGRES_CONTAINER_NAME=${ORG_NAME,,}_postgres
BACKEND_CONTAINER_NAME=${ORG_NAME,,}_backend
FRONTEND_CONTAINER_NAME=${ORG_NAME,,}_frontend

# ===============================
# DEVELOPMENT SETTINGS
# ===============================
# Enable hot reloading for frontend
CHOKIDAR_USEPOLLING=true

# Debug Settings
DEBUG=false
LOG_LEVEL=INFO
EOF

echo ""
echo "✅ Configuration file created successfully!"
echo ""
echo "📋 Your Configuration:"
echo "   • Organization: ${ORG_NAME}"
echo "   • Frontend URL: http://localhost:${FRONTEND_PORT}"
echo "   • Backend URL: http://localhost:${BACKEND_PORT}"
echo "   • Database Port: ${DB_PORT}"
echo "   • Admin Email: ${ADMIN_EMAIL}"
echo ""
echo "🔐 Security Credentials (SAVE THESE!):"
echo "   • Admin Username: admin"
echo "   • Admin Password: ${ADMIN_PASSWORD}"
echo "   • Database Password: ${POSTGRES_PASSWORD}"
echo ""
echo "🚀 Next Steps:"
echo "   1. Run: docker-compose up -d"
echo "   2. Access: http://localhost:${FRONTEND_PORT}"
echo "   3. Login with admin credentials above"
echo ""
echo "💾 Important: Save your admin password somewhere secure!"
echo ""
