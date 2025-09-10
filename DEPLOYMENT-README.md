# 🏢 College Inventory Management System

A comprehensive inventory management system for educational institutions, built with React, FastAPI, and PostgreSQL.

## 🚀 Quick Start

### Prerequisites
- Docker and Docker Compose
- Git

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd inventory-project
```

### 2. Setup Configuration
**For Windows (PowerShell):**
```powershell
.\setup.ps1
```

**For Linux/Mac:**
```bash
chmod +x setup.sh
./setup.sh
```

**Manual Setup:**
```bash
cp .env.example .env
# Edit .env file with your settings
```

### 3. Start the Application
```bash
docker-compose up -d
```

### 4. Access the System
- **Frontend**: http://localhost:5173 (or your configured port)
- **Backend API**: http://localhost:8001 (or your configured port)
- **Database**: localhost:5433 (external access)

### 5. Login
Use the admin credentials generated during setup (displayed in terminal).

---

## 🔧 Configuration

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `POSTGRES_PASSWORD` | Database password | Auto-generated |
| `JWT_SECRET_KEY` | JWT signing secret | Auto-generated |
| `ADMIN_PASSWORD` | Admin user password | Auto-generated |
| `FRONTEND_PORT` | Frontend port | 5173 |
| `BACKEND_PORT` | Backend port | 8001 |
| `POSTGRES_EXTERNAL_PORT` | Database external port | 5433 |

### Customization for Different Institutions

1. **Run setup script** - automatically generates secure credentials
2. **Edit .env file** - customize organization name, ports, etc.
3. **Update branding** - modify `VITE_APP_NAME` in .env

---

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   React Frontend│    │  FastAPI Backend│    │  PostgreSQL DB  │
│   (Port 5173)   │◄──►│   (Port 8001)   │◄──►│   (Port 5433)   │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### Components
- **Frontend**: React 19 with Material-UI, Vite dev server
- **Backend**: FastAPI with JWT authentication, OCR processing
- **Database**: PostgreSQL 15 with complete schema
- **Infrastructure**: Docker containers with health checks

---

## 📋 Features

### Core Functionality
- ✅ **Student Management** - Registration, profiles, academic info
- ✅ **Product Inventory** - Equipment tracking, categories, status
- ✅ **Order Management** - Lending requests, approvals, returns
- ✅ **Invoice System** - Automated billing, OCR processing
- ✅ **Authentication** - JWT-based secure login
- ✅ **Analytics** - Reports, dashboards, insights

### Advanced Features
- 🔍 **OCR Processing** - Extract data from invoice images
- 📊 **Real-time Analytics** - Live dashboard updates
- 🔐 **Role-based Access** - Admin and user permissions
- 📱 **Responsive Design** - Mobile-friendly interface
- 🔄 **Automated Workflows** - Order-to-invoice automation

---

## 🛠️ Development

### Local Development
```bash
# Start in development mode
docker-compose up

# View logs
docker-compose logs -f backend
docker-compose logs -f frontend

# Access database
docker-compose exec postgres psql -U postgres -d inventory_management
```

### Database Management
```bash
# Backup database
docker-compose exec postgres pg_dump -U postgres inventory_management > backup.sql

# Restore database
docker-compose exec -T postgres psql -U postgres inventory_management < backup.sql

# Reset database
docker-compose down --volumes
docker-compose up -d
```

---

## 🚀 Deployment

### Production Deployment

1. **Prepare environment:**
```bash
# Clone repository
git clone <repo-url>
cd inventory-project

# Run setup for production
./setup.ps1  # or ./setup.sh
```

2. **Configure for production:**
```bash
# Edit .env file
NODE_ENV=production
DEBUG=false
```

3. **Deploy with Docker:**
```bash
docker-compose -f docker-compose.yml up -d
```

### Cloud Deployment Options

#### Docker Swarm
```bash
docker swarm init
docker stack deploy -c docker-compose.yml inventory-system
```

#### Kubernetes
```bash
# Convert docker-compose to k8s
kompose convert
kubectl apply -f .
```

#### Cloud Providers
- **AWS**: ECS, EC2, RDS
- **Azure**: Container Instances, Azure Database
- **GCP**: Cloud Run, Cloud SQL

---

## 🔒 Security

### Built-in Security Features
- 🔐 **JWT Authentication** - Secure token-based auth
- 🛡️ **Password Hashing** - bcrypt with salt
- 🔒 **CORS Protection** - Configurable origins
- 🔑 **Environment Secrets** - No hardcoded credentials
- 🛠️ **SQL Injection Protection** - Parameterized queries

### Security Best Practices
1. **Change default passwords** immediately
2. **Use strong JWT secrets** (auto-generated)
3. **Enable HTTPS** in production
4. **Regular security updates**
5. **Database backups** and encryption

---

## 📖 API Documentation

Once running, access interactive API docs:
- **Swagger UI**: http://localhost:8001/docs
- **ReDoc**: http://localhost:8001/redoc

### Key API Endpoints
```
POST /api/auth/login          - User authentication
GET  /api/students           - List students
GET  /api/products           - List products
POST /api/orders             - Create order
POST /api/invoices/ocr/extract - OCR processing
```

---

## 🗄️ Database Schema

### Core Tables (16 total)
- `students` - Student information
- `products` - Inventory items
- `orders` - Lending requests
- `invoices` - Billing records
- `users` - System users
- `categories` - Product categories
- And more...

### Sample Data
The system includes comprehensive sample data for testing:
- 50+ students across departments
- 100+ inventory items
- Sample orders and invoices
- Admin user account

---

## 🆘 Troubleshooting

### Common Issues

#### Port Conflicts
```bash
# Check port usage
netstat -tulpn | grep :5173
netstat -tulpn | grep :8001

# Change ports in .env file
FRONTEND_PORT=3000
BACKEND_PORT=8000
```

#### Database Connection Issues
```bash
# Check database status
docker-compose exec postgres pg_isready

# View database logs
docker-compose logs postgres
```

#### OCR Not Working
```bash
# Check Tesseract installation
docker-compose exec backend tesseract --version

# View backend logs
docker-compose logs backend | grep OCR
```

### Getting Help
1. Check logs: `docker-compose logs`
2. Verify environment: `cat .env`
3. Check container status: `docker-compose ps`
4. Reset system: `docker-compose down --volumes && docker-compose up -d`

---

## 📊 System Requirements

### Minimum Requirements
- **RAM**: 4GB
- **Storage**: 10GB
- **CPU**: 2 cores
- **OS**: Windows 10/Linux/macOS

### Recommended Requirements
- **RAM**: 8GB+
- **Storage**: 20GB+
- **CPU**: 4 cores+
- **Network**: Stable internet connection

---

## 🤝 Contributing

1. Fork the repository
2. Create feature branch: `git checkout -b feature/new-feature`
3. Commit changes: `git commit -am 'Add new feature'`
4. Push to branch: `git push origin feature/new-feature`
5. Submit pull request

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 📞 Support

For technical support or questions:
- 📧 Email: admin@yourinstitution.edu
- 📖 Documentation: See this README
- 🐛 Issues: GitHub Issues tab

---

**🎓 Built for Educational Excellence** 

*Streamlining inventory management for academic institutions worldwide.*
