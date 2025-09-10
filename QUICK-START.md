# 🚀 INI Inventory Management System - Quick Start Guide

## 🎯 **One-Command Setup for Fresh Clone**

### **Step 1: Clone Repository**
```powershell
git clone https://github.com/kidneykidney/ini.git
cd ini
```

### **Step 2: Run Setup Script**
```powershell
# Copy and run this complete setup command:
mkdir sample_invoices -Force; mkdir backend\uploads -Force; echo "Sample invoices directory for OCR processing" > sample_invoices\README.md; echo "Uploads directory for file storage" > backend\uploads\README.md; docker-compose up -d
```

### **Step 3: Wait and Access (2-3 minutes)**
- **Frontend**: http://localhost:5173
- **Backend**: http://localhost:8001  
- **Login**: admin / password123

---

## ✅ **Quick Health Check**
```powershell
# Run this to verify everything is working:
docker-compose ps; try { $h = Invoke-RestMethod http://localhost:8001/health; $f = Invoke-WebRequest http://localhost:5173 -UseBasicParsing; Write-Host "✅ Backend: $($h.status)" -ForegroundColor Green; Write-Host "✅ Frontend: HTTP $($f.StatusCode)" -ForegroundColor Green } catch { Write-Host "⏳ Still starting..." -ForegroundColor Yellow }
```

---

## 🛠️ **If Something Goes Wrong**

### **Missing Directory Error:**
```powershell
mkdir sample_invoices -Force
mkdir backend\uploads -Force
docker-compose up -d --build
```

### **Container Conflicts:**
```powershell
docker-compose down --remove-orphans
docker-compose up -d
```

### **Nuclear Reset (if all else fails):**
```powershell
docker-compose down --volumes --remove-orphans; docker system prune -f; mkdir sample_invoices -Force; mkdir backend\uploads -Force; docker-compose up -d --build
```

---

## 🎉 **Success Indicators**
- ✅ 3 containers running (docker-compose ps)
- ✅ Backend returns "healthy"
- ✅ Frontend shows HTTP 200
- ✅ Can login at http://localhost:5173

**Total setup time: 5 minutes maximum!**
