# 🚀 INI Inventory Management System - Ultra-Simple Setup

## 🎯 **For First-Time Users - Just 3 Steps!**

### **Option 1: Super Easy (Recommended)**
```powershell
git clone https://github.com/kidneykidney/ini.git
cd ini
.\EASY-START.ps1
```
**That's it! The script does everything automatically.**

### **Option 2: Manual Setup**
```powershell
git clone https://github.com/kidneykidney/ini.git
cd ini
mkdir sample_invoices -Force
mkdir backend\uploads -Force
docker-compose up -d
```

### **Step 3: Access Your System (after 2-3 minutes)**
- **Dashboard**: http://localhost:5173
- **API**: http://localhost:8001
- **Login**: admin / password123

---

## 🎉 **What You Get**

✅ **Complete Inventory Management System**
- Product catalog with categories
- Supplier and customer management  
- Purchase and sales orders
- Stock tracking with low-stock alerts

✅ **Invoice OCR Processing**
- Upload invoice images/PDFs
- Automatic data extraction with Tesseract
- Smart invoice processing

✅ **Analytics Dashboard**
- Sales reports and trends
- Inventory analytics
- Business insights

✅ **Secure Authentication**
- JWT token-based auth
- User management
- Secure API endpoints

---

## 📊 **System Components**

- **Frontend**: React 19 + Material-UI + Vite
- **Backend**: FastAPI + Python 3.11
- **Database**: PostgreSQL 15 (19 tables, fully containerized)
- **OCR**: Tesseract 5.5.0
- **Deployment**: Docker Compose

---

## 🛠️ **Troubleshooting**

### **Problem: Docker build fails with "sample_invoices not found"**
```powershell
mkdir sample_invoices -Force
docker-compose up -d --build
```

### **Problem: Container name conflicts**
```powershell
docker-compose down --remove-orphans
docker-compose up -d
```

### **Problem: Frontend shows blank page**
- Wait 2-3 minutes for full startup
- Try hard refresh (Ctrl + F5)
- Check status: `docker-compose ps`

### **Problem: Services won't start**
```powershell
# Nuclear option - complete reset
docker-compose down --volumes --remove-orphans
docker system prune -f
mkdir sample_invoices -Force
mkdir backend\uploads -Force
docker-compose up -d --build
```

---

## 🔄 **Daily Operations**

### **Start System**
```powershell
docker-compose up -d
```

### **Stop System**
```powershell
docker-compose down
```

### **View Logs**
```powershell
docker-compose logs -f
```

### **System Status**
```powershell
docker-compose ps
```

---

## 📱 **Quick Commands**

### **Health Check**
```powershell
try { $h = Invoke-RestMethod http://localhost:8001/health; $f = Invoke-WebRequest http://localhost:5173 -UseBasicParsing; Write-Host "Backend: $($h.status), Frontend: HTTP $($f.StatusCode)" } catch { "System starting..." }
```

### **Database Access**
```powershell
docker-compose exec postgres psql -U postgres -d inventory_management
```

### **View Container Resources**
```powershell
docker stats
```

---

## 🎯 **Success Indicators**

You know everything is working when:
- ✅ `docker-compose ps` shows 3 healthy containers
- ✅ http://localhost:5173 loads the dashboard
- ✅ You can login with admin/password123
- ✅ Backend health endpoint returns "healthy"

---

## 📞 **Need Help?**

1. **Check logs**: `docker-compose logs [frontend|backend|postgres]`
2. **Verify Docker**: `docker --version`
3. **Check ports**: `netstat -an | findstr "5173 8001 5433"`
4. **System resources**: `docker system df`

---

## 🏆 **Features Overview**

### **Dashboard**
- Real-time inventory status
- Sales and purchase summaries
- Low stock alerts
- Recent activity feed

### **Inventory Management**
- Add/edit products with categories
- Track stock levels and movements
- Set reorder points and alerts
- Bulk operations and import/export

### **Invoice Processing**
- OCR-powered invoice scanning
- Automatic data extraction
- Invoice approval workflow
- Integration with accounting

### **Reports & Analytics**
- Sales trend analysis
- Inventory turnover reports
- Profit/loss statements
- Custom date range reports

---

**🎉 Total setup time: 5 minutes maximum!**
**🚀 Zero configuration required - everything is pre-configured!**
**📦 Completely self-contained - no external dependencies!**

---

*This system runs completely independently with its own database, authentication, and all required services containerized.*
