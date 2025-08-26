# 🚀 **Hướng dẫn Deploy Sephora Scraper lên GitHub và Vercel**

## 📋 **Prerequisites**

Trước khi bắt đầu, hãy đảm bảo bạn có:

- ✅ **Git** đã được cài đặt
- ✅ **Node.js** (version 14+)
- ✅ **GitHub account**
- ✅ **Vercel account** (miễn phí)
- ✅ **ScrapeOps API key** (để test ứng dụng)

## 🔧 **Bước 1: Chuẩn bị dự án**

### **1.1 Cài đặt dependencies**
```bash
npm install
```

### **1.2 Test ứng dụng local**
```bash
# Terminal 1: Backend
npm run server

# Terminal 2: Frontend  
npm start
```

Đảm bảo ứng dụng chạy bình thường trên:
- Backend: http://localhost:5001
- Frontend: http://localhost:3000

## 🌐 **Bước 2: Tạo GitHub Repository**

### **2.1 Tạo repository mới trên GitHub**
1. Truy cập [GitHub.com](https://github.com)
2. Click "New repository"
3. Đặt tên: `sephora-scraper`
4. Chọn "Public" hoặc "Private"
5. **KHÔNG** check "Add a README file" (đã có sẵn)
6. Click "Create repository"

### **2.2 Setup Git repository local**
```bash
# Chạy script tự động
git-setup.bat

# Hoặc chạy thủ công:
git init
git add .
git commit -m "Initial commit: Sephora Scraper"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/sephora-scraper.git
git push -u origin main
```

## 🚀 **Bước 3: Deploy lên Vercel**

### **3.1 Deploy tự động (Khuyến nghị)**
1. Truy cập [Vercel.com](https://vercel.com)
2. Đăng nhập bằng GitHub account
3. Click "New Project"
4. Import repository `sephora-scraper`
5. Cấu hình project:
   - **Framework Preset**: Other
   - **Root Directory**: `./`
   - **Build Command**: `npm run build`
   - **Output Directory**: `build`
6. Click "Deploy"

### **3.2 Deploy bằng Vercel CLI**
```bash
# Cài đặt Vercel CLI
npm install -g vercel

# Login vào Vercel
vercel login

# Deploy
vercel

# Deploy production
vercel --prod
```

### **3.3 Cấu hình Environment Variables trên Vercel**
1. Vào project dashboard trên Vercel
2. Click "Settings" → "Environment Variables"
3. Thêm biến:
   - **Name**: `SCRAPEOPS_API_KEY`
   - **Value**: API key của bạn
   - **Environment**: Production, Preview, Development

## ⚙️ **Bước 4: Cấu hình Vercel**

### **4.1 Cập nhật vercel.json (nếu cần)**
```json
{
  "version": 2,
  "name": "sephora-scraper",
  "builds": [
    {
      "src": "server.js",
      "use": "@vercel/node"
    },
    {
      "src": "package.json",
      "use": "@vercel/static-build",
      "config": {
        "distDir": "build"
      }
    }
  ],
  "routes": [
    {
      "src": "/api/(.*)",
      "dest": "/server.js"
    },
    {
      "src": "/(.*)",
      "dest": "/build/$1"
    }
  ]
}
```

### **4.2 Cấu hình Functions**
- **Max Duration**: 30 seconds (cho serverless functions)
- **Memory**: 1024 MB (mặc định)

## 🔍 **Bước 5: Test Deployment**

### **5.1 Kiểm tra Frontend**
- Truy cập URL của Vercel (ví dụ: https://sephora-scraper.vercel.app)
- Đảm bảo giao diện hiển thị đúng
- Test các tab và navigation

### **5.2 Kiểm tra Backend API**
```bash
# Test health endpoint
curl https://your-app.vercel.app/api/health

# Kết quả mong đợi: {"ok":true}
```

### **5.3 Test Scraping Functionality**
1. Mở ứng dụng trên Vercel
2. Nhập ScrapeOps API key
3. Test với một URL Sephora đơn giản
4. Kiểm tra kết quả

## 🚨 **Troubleshooting**

### **Lỗi Build Failed**
```bash
# Kiểm tra build local
npm run build

# Kiểm tra lỗi trong Vercel logs
# Vào project dashboard → Functions → View Function Logs
```

### **Lỗi API 500**
- Kiểm tra environment variables
- Kiểm tra server.js có lỗi syntax không
- Kiểm tra Vercel function logs

### **Lỗi CORS**
- Đảm bảo CORS đã được cấu hình trong server.js
- Kiểm tra domain trong Vercel

### **Lỗi Timeout**
- Tăng `maxDuration` trong vercel.json
- Tối ưu hóa code để chạy nhanh hơn

## 📱 **Bước 6: Custom Domain (Tùy chọn)**

### **6.1 Thêm custom domain**
1. Vào Vercel dashboard
2. Settings → Domains
3. Add domain
4. Cấu hình DNS records

### **6.2 SSL Certificate**
- Vercel tự động cung cấp SSL
- Không cần cấu hình thêm

## 🔄 **Bước 7: Continuous Deployment**

### **7.1 Auto-deploy từ GitHub**
- Vercel tự động deploy khi push code mới
- Mỗi commit sẽ tạo preview deployment
- Merge vào main branch sẽ deploy production

### **7.2 Preview Deployments**
- Mỗi Pull Request sẽ có preview URL
- Test changes trước khi merge
- Share preview URL với team

## 📊 **Monitoring và Analytics**

### **7.1 Vercel Analytics**
- Page views
- Performance metrics
- Error tracking

### **7.2 Function Logs**
- API call logs
- Error logs
- Performance metrics

## 🎯 **Best Practices**

### **7.1 Code Quality**
- Sử dụng ESLint và Prettier
- Test code trước khi push
- Commit messages rõ ràng

### **7.2 Security**
- Không commit API keys
- Sử dụng environment variables
- Kiểm tra dependencies vulnerabilities

### **7.3 Performance**
- Optimize bundle size
- Lazy load components
- Cache static assets

## 🎉 **Hoàn thành!**

Sau khi hoàn thành tất cả bước, bạn sẽ có:

- ✅ **GitHub repository** với source code
- ✅ **Vercel deployment** với live URL
- ✅ **Auto-deploy** từ GitHub
- ✅ **Production-ready** application

## 📞 **Hỗ trợ**

Nếu gặp vấn đề:

1. **Vercel Documentation**: [vercel.com/docs](https://vercel.com/docs)
2. **GitHub Help**: [help.github.com](https://help.github.com)
3. **Vercel Community**: [github.com/vercel/vercel/discussions](https://github.com/vercel/vercel/discussions)

---

**Happy Deploying! 🚀**
