# 🔧 Khắc phục lỗi 404 - Sephora Scraper

## ❌ **Lỗi thường gặp: Failed to load resource: 404 (Not Found)**

### **Nguyên nhân:**
1. **Backend server chưa khởi động** trên port 5001
2. **Frontend React app** đang cố gắng gọi API nhưng server chưa sẵn sàng
3. **Proxy configuration** không hoạt động đúng
4. **Port conflict** - port 5001 đã được sử dụng bởi ứng dụng khác

### **🔍 Kiểm tra trạng thái:**

#### **1. Kiểm tra Backend Server:**
```bash
# Kiểm tra port 5001 có đang được sử dụng không
netstat -an | findstr :5001

# Kết quả mong đợi:
# TCP    0.0.0.0:5001           0.0.0.0:0              LISTENING
```

#### **2. Kiểm tra Frontend:**
```bash
# Kiểm tra port 3000 có đang được sử dụng không
netstat -an | findstr :3000

# Kết quả mong đợi:
# TCP    0.0.0.0:3000           0.0.0.0:0              LISTENING
```

#### **3. Test API trực tiếp:**
```bash
# Sử dụng PowerShell để test API
Invoke-WebRequest -Uri "http://localhost:5001/health" -Method GET

# Kết quả mong đợi: StatusCode: 200
```

### **🚀 Khắc phục:**

#### **Phương pháp 1: Sử dụng script restart (Khuyến nghị)**
```bash
# Chạy file restart.bat
restart.bat
```

#### **Phương pháp 2: Restart thủ công**
```bash
# 1. Dừng tất cả Node.js processes
taskkill /f /im node.exe

# 2. Khởi động backend
npm run server

# 3. Mở terminal mới và khởi động frontend
npm start
```

#### **Phương pháp 3: Chạy cả hai cùng lúc**
```bash
# Sử dụng concurrently để chạy cả frontend và backend
npm run dev
```

### **⚙️ Cấu hình API:**

#### **File cấu hình:** `src/config/api.js`
```javascript
const API_CONFIG = {
  BASE_URL: 'http://localhost:5001',
  ENDPOINTS: {
    SCRAPE: '/api/scrape',
    SCRAPE_BATCH: '/api/scrape/batch',
    SCRAPE_VARIANTS: '/api/scrape/variants',
    HEALTH: '/health'
  }
};
```

#### **Sử dụng trong component:**
```javascript
import { API_URLS } from '../config/api';

// Thay vì:
// axios.post('/api/scrape/batch', data)

// Sử dụng:
// axios.post(API_URLS.SCRAPE_BATCH, data)
```

### **🔍 Debug thêm:**

#### **1. Kiểm tra Console Browser:**
- Mở Developer Tools (F12)
- Xem tab Console để kiểm tra lỗi chi tiết
- Xem tab Network để kiểm tra API calls

#### **2. Kiểm tra Terminal:**
- Xem logs của backend server
- Xem logs của frontend React app

#### **3. Kiểm tra Ports:**
```bash
# Kiểm tra tất cả ports đang được sử dụng
netstat -an | findstr LISTENING
```

### **📋 Checklist khắc phục:**

- [ ] Backend server đang chạy trên port 5001
- [ ] Frontend React app đang chạy trên port 3000
- [ ] API endpoint `/health` trả về status 200
- [ ] Không có port conflict
- [ ] CORS đã được cấu hình đúng
- [ ] API calls sử dụng đúng URL

### **🚨 Nếu vẫn gặp lỗi:**

1. **Kiểm tra firewall** - có thể chặn port 5001
2. **Kiểm tra antivirus** - có thể chặn Node.js
3. **Restart máy tính** - để clear tất cả port conflicts
4. **Kiểm tra Node.js version** - đảm bảo tương thích

### **📞 Hỗ trợ:**
Nếu vẫn gặp vấn đề, hãy cung cấp:
- Screenshot lỗi từ Console
- Output từ terminal
- Node.js version: `node --version`
- NPM version: `npm --version`
