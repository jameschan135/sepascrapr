@echo off
echo 🚀 Setting up Git repository for Sephora Scraper...
echo.

echo 📁 Initializing Git repository...
git init

echo.
echo 📝 Adding all files to Git...
git add .

echo.
echo 💾 Making initial commit...
git commit -m "Initial commit: Sephora Scraper with React frontend and Node.js backend"

echo.
echo 🔗 Adding remote origin...
echo Please enter your GitHub username:
set /p GITHUB_USERNAME=
git remote add origin https://github.com/%GITHUB_USERNAME%/sephora-scraper.git

echo.
echo 🌿 Setting main branch...
git branch -M main

echo.
echo 🚀 Pushing to GitHub...
git push -u origin main

echo.
echo ✅ Git setup completed!
echo 🌍 Your repository is now available at: https://github.com/%GITHUB_USERNAME%/sephora-scraper
echo.
echo 📋 Next steps:
echo 1. Go to https://vercel.com
echo 2. Click "New Project"
echo 3. Import your GitHub repository
echo 4. Configure environment variables
echo 5. Deploy!
pause
