# 🎯 Independent Inventory Management System

> **Fully containerized, zero-configuration inventory management system that runs anywhere with Docker!**

[![Docker](https://img.shields.io/badge/Docker-Ready-blue?logo=docker)](https://docker.com)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-blue?logo=postgresql)](https://postgresql.org)
[![React](https://img.shields.io/badge/React-19-blue?logo=react)](https://reactjs.org)
[![FastAPI](https://img.shields.io/badge/FastAPI-Latest-green?logo=fastapi)](https://fastapi.tiangolo.com)

## ✨ Features

### 🏢 Complete Business Solution
- **Student Management** - Registration, profiles, and tracking
- **Product Catalog** - Categories, inventory, and stock management
- **Order Processing** - Complete order lifecycle management
- **Invoice System** - OCR processing, automated workflows
- **Analytics Dashboard** - Real-time insights and reporting
- **User Authentication** - JWT-based secure access

### 🔒 Security & Independence
- **Zero Configuration** - Auto-generated passwords and secrets
- **Container Isolation** - No local database dependencies
- **Portable Deployment** - Runs on any Docker-capable system
- **Secure by Default** - CORS protection, encrypted communications

### 🚀 Technology Stack
- **Frontend**: React 19 + Material-UI + Vite
- **Backend**: FastAPI + Python 3.11
- **Database**: PostgreSQL 15 with 19 tables
- **OCR**: Tesseract 5.5.0 for invoice processing
- **Containerization**: Docker + Docker Compose

## 🎯 Quick Start (3 Commands)

### Prerequisites
- Docker Desktop or Docker Engine
- 4GB+ RAM recommended

### Deploy Anywhere
```bash
# 1. Clone repository
git clone <repository-url>
cd inventory-project

# 2. Deploy (one command!)
docker-compose up -d

# 3. Access system
# Frontend: http://localhost:5173
# Backend: http://localhost:8001
# API Docs: http://localhost:8001/docs
```

### Alternative: Quick Deploy Script
```powershell
# For PowerShell users
.\QUICK-DEPLOY.ps1
```

## 📊 What's Included

### Database Schema (19 Tables)
- `students` - Student profiles and information
- `products` - Product catalog with categories
- `categories` - Product categorization system
- `orders` - Order management and tracking
- `invoices` - Invoice processing and storage
- `inventory_transactions` - Stock movement tracking
- `system_settings` - Configuration management
- Plus 12 additional tables for complete functionality

### Sample Data Ready
- **Students**: 2 sample student profiles
- **Products**: 1 sample product with details
- **Categories**: 5 product categories
- **Orders**: 1 sample order for testing
- **Invoices**: 12 sample invoices with OCR data

### API Endpoints (20+)
- Authentication (`/api/auth/*`)
- Student management (`/api/students/*`)
- Product management (`/api/products/*`)
- Order processing (`/api/orders/*`)
- Invoice handling (`/api/invoices/*`)
- Analytics (`/api/analytics/*`)
- Settings (`/api/settings/*`)

## 🔍 System Verification

### Health Checks
```bash
# Backend health
curl http://localhost:8001/health

# Database connection
docker-compose exec postgres pg_isready -U postgres

# Container status
docker-compose ps
```

### Quick Verification Script
```powershell
.\verify-simple.ps1
```

## 🎉 Independence Verified!

This system is **completely self-contained** and requires:
- ❌ No local PostgreSQL installation
- ❌ No manual database setup
- ❌ No configuration files to edit
- ❌ No hardcoded passwords
- ✅ Only Docker and this repository!

**Ready to deploy anywhere!** 🚀
