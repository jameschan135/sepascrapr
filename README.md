# 🛍️ Sephora Scraper

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/YOUR_USERNAME/sephora-scraper)

Công cụ crawl dữ liệu sản phẩm từ Sephora.com với hỗ trợ proxy và batch processing.

## ✨ **Tính năng chính**

### 🔗 **URL List Scraper**
- Crawl nhiều URL sản phẩm cùng lúc
- Hỗ trợ ScrapeOps proxy và proxy tùy chỉnh
- Batch processing với concurrency control
- Xuất kết quả ra file CSV

### 🎨 **Variants Scraper** ⭐
- **Scrape tất cả variants của một sản phẩm**
- Tự động phát hiện các biến thể (màu sắc, kích thước, v.v.)
- Trích xuất SKU và tạo link cho từng variant
- Xuất kết quả ra file Excel với tên sản phẩm

## 🚀 **Demo**

**Live Demo:** [https://sephora-scraper.vercel.app](https://sephora-scraper.vercel.app)

## 🛠️ **Công nghệ sử dụng**

- **Frontend:** React 18, CSS3, Lucide Icons
- **Backend:** Node.js, Express.js
- **Web Scraping:** Cheerio, Axios
- **Proxy Service:** ScrapeOps integration
- **Deployment:** Vercel

## 📦 **Cài đặt**

### **Local Development**

```bash
# Clone repository
git clone https://github.com/YOUR_USERNAME/sephora-scraper.git
cd sephora-scraper

# Cài đặt dependencies
npm install

# Chạy cả frontend và backend
npm run dev

# Hoặc chạy riêng lẻ
npm run server    # Backend (port 5001)
npm start         # Frontend (port 3000)
```

### **Environment Variables**

Tạo file `.env` trong thư mục gốc:

```env
# ScrapeOps API Key (bắt buộc)
SCRAPEOPS_API_KEY=your_api_key_here

# Server Port (tùy chọn)
PORT=5001
```

## 🌐 **Sử dụng**

### **1. URL List Scraper**
1. Chuyển sang tab "Danh sách URL"
2. Nhập danh sách URL sản phẩm Sephora
3. Cấu hình proxy (khuyến nghị ScrapeOps)
4. Chọn chế độ xử lý (tuần tự hoặc batch)
5. Click "Bắt đầu Crawl"
6. Xuất kết quả ra CSV

### **2. Variants Scraper**
1. Chuyển sang tab "Variants Scraper"
2. Nhập URL sản phẩm Sephora
3. Cấu hình proxy
4. Click "Bắt đầu Scrape Variants"
5. Xuất kết quả ra Excel

## 🔧 **API Endpoints**

- `POST /api/scrape` - Scrape một sản phẩm
- `POST /api/scrape/batch` - Scrape nhiều sản phẩm
- `POST /api/scrape/variants` - Scrape variants của sản phẩm
- `GET /health` - Kiểm tra trạng thái server

## 📊 **Cấu trúc dữ liệu**

### **Product Data**
```json
{
  "id": "string",
  "name": "string",
  "brand": "string",
  "price": "string",
  "rating": "number",
  "reviews": "number",
  "url": "string",
  "sku": "string",
  "inStock": "boolean"
}
```

### **Variant Data**
```json
{
  "id": "string",
  "sku": "string",
  "name": "string",
  "url": "string",
  "imageUrl": "string"
}
```

## 🚀 **Deploy lên Vercel**

### **Tự động (Khuyến nghị)**
1. Click vào button "Deploy with Vercel" ở trên
2. Đăng nhập vào Vercel
3. Cấu hình environment variables
4. Deploy

### **Thủ công**
```bash
# Cài đặt Vercel CLI
npm i -g vercel

# Login vào Vercel
vercel login

# Deploy
vercel

# Hoặc deploy production
vercel --prod
```

### **Environment Variables trên Vercel**
- `SCRAPEOPS_API_KEY`: API key của ScrapeOps

## 📁 **Cấu trúc project**

```
sephora-scraper/
├── src/
│   ├── components/
│   │   └── SephoraScraper.js    # Component chính
│   ├── config/
│   │   └── api.js               # Cấu hình API
│   └── styles/
│       └── SephoraScraper.css   # CSS styles
├── server.js                     # Backend API
├── package.json                  # Dependencies
├── .gitignore                    # Git ignore rules
└── README.md                     # Documentation
```

## ⚠️ **Lưu ý quan trọng**

- **ScrapeOps API key**: Cần thiết để bypass rate limiting
- **Proxy US**: Khuyến nghị sử dụng để có kết quả tốt nhất
- **Rate limiting**: Tuân thủ giới hạn của ScrapeOps
- **Legal**: Đảm bảo tuân thủ ToS của Sephora

## 🤝 **Đóng góp**

1. Fork project
2. Tạo feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Mở Pull Request

## 📝 **License**

Distributed under the MIT License. See `LICENSE` for more information.

## 📞 **Liên hệ**

- **GitHub:** [@YOUR_USERNAME](https://github.com/YOUR_USERNAME)
- **Project Link:** [https://github.com/YOUR_USERNAME/sephora-scraper](https://github.com/YOUR_USERNAME/sephora-scraper)

## 🙏 **Acknowledgments**

- [ScrapeOps](https://scrapeops.io/) - Proxy service
- [Cheerio](https://cheerio.js.org/) - HTML parsing
- [Vercel](https://vercel.com/) - Deployment platform
