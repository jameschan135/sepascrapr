@echo off
echo 🚀 Deploying Sephora Scraper to Vercel...
echo.

echo 📦 Building project...
npm run build

echo.
echo 🔧 Installing Vercel CLI...
npm install -g vercel

echo.
echo 🌐 Deploying to Vercel...
vercel --prod

echo.
echo ✅ Deployment completed!
echo 🌍 Your app should be available at: https://sephora-scraper.vercel.app
pause
