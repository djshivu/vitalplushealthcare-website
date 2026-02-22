@echo off
echo ========================================
echo   GitHub Deployment Helper
echo   Vital Pulse Healthcare Website
echo ========================================
echo.

echo This script will help you deploy to GitHub Pages
echo.
echo Prerequisites:
echo - Git must be installed
echo - You must have a GitHub account
echo.
echo Press any key to continue or Ctrl+C to cancel...
pause > nul

echo.
echo Step 1: Initializing Git repository...
git init

echo.
echo Step 2: Adding all files...
git add .

echo.
echo Step 3: Creating initial commit...
git commit -m "Initial commit - Vital Pulse Healthcare website"

echo.
echo ========================================
echo   Repository initialized successfully!
echo ========================================
echo.
echo NEXT STEPS:
echo.
echo 1. Go to https://github.com
echo 2. Click the + icon and select "New repository"
echo 3. Name it: vitalplushealthcare-website
echo 4. Keep it PUBLIC
echo 5. Do NOT initialize with README
echo 6. Create the repository
echo.
echo 7. Then run these commands:
echo.
echo    git remote add origin https://github.com/YOUR_USERNAME/vitalplushealthcare-website.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 8. Enable GitHub Pages in Settings ^> Pages
echo 9. Add custom domain: www.vitalplushealthcare.com
echo.
echo For detailed instructions, see DEPLOYMENT.md
echo.
echo Press any key to close...
pause > nul
