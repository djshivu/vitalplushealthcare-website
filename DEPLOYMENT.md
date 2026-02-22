# GitHub Pages Deployment Guide for Vital Pulse Healthcare Website

## Prerequisites
- GitHub account
- Git installed on your computer
- Domain: www.vitalplushealthcare.com (already purchased)

## Step-by-Step Deployment Instructions

### Step 1: Initialize Git Repository

Open PowerShell and navigate to your project folder:

```powershell
cd C:\vitalplushealthcare-website
git init
git add .
git commit -m "Initial commit - Vital Pulse Healthcare website"
```

### Step 2: Create GitHub Repository

1. Go to https://github.com
2. Click the "+" icon in the top right corner
3. Select "New repository"
4. Repository name: `vitalplushealthcare-website` (or any name you prefer)
5. Keep it Public (required for free GitHub Pages)
6. Do NOT initialize with README (we already have one)
7. Click "Create repository"

### Step 3: Push to GitHub

Copy the commands from GitHub and run them in PowerShell:

```powershell
git remote add origin https://github.com/YOUR_USERNAME/vitalplushealthcare-website.git
git branch -M main
git push -u origin main
```

Replace `YOUR_USERNAME` with your actual GitHub username.

### Step 4: Enable GitHub Pages

1. Go to your repository on GitHub
2. Click "Settings" (top menu)
3. Scroll down and click "Pages" in the left sidebar
4. Under "Source":
   - Select branch: `main`
   - Select folder: `/ (root)`
5. Click "Save"
6. Wait 1-2 minutes for deployment

Your site will be available at: `https://YOUR_USERNAME.github.io/vitalplushealthcare-website/`

### Step 5: Configure Custom Domain

#### A. In GitHub Pages Settings:

1. Still in Settings > Pages
2. Under "Custom domain", enter: `www.vitalplushealthcare.com`
3. Click "Save"
4. Wait for DNS check (may take a few minutes)
5. Once verified, check "Enforce HTTPS"

#### B. In Your Domain Registrar (GoDaddy, Namecheap, etc.):

Add the following DNS records:

**CNAME Record:**
```
Type: CNAME
Name: www
Value: YOUR_USERNAME.github.io
TTL: 3600 (or default)
```

**A Records (for apex domain):**
```
Type: A
Name: @ (or leave blank for root domain)
Value: 185.199.108.153
TTL: 3600

Type: A
Name: @
Value: 185.199.109.153
TTL: 3600

Type: A
Name: @
Value: 185.199.110.153
TTL: 3600

Type: A
Name: @
Value: 185.199.111.153
TTL: 3600
```

**Note:** DNS propagation can take 24-48 hours, but usually happens within a few hours.

### Step 6: Verify Deployment

After DNS propagation:
1. Visit https://www.vitalplushealthcare.com
2. Check that the site loads correctly
3. Test all pages (Home, About, Products, Contact)
4. Test on mobile devices
5. Verify all 21 product pages work

## Making Updates

### To update your website:

1. Make changes to your files locally
2. Test changes by opening HTML files in a browser
3. Commit and push changes:

```powershell
cd C:\vitalplushealthcare-website
git add .
git commit -m "Description of changes"
git push
```

Changes will appear on your live site within 1-2 minutes.

## Common Issues and Solutions

### Issue: Site not loading
- **Solution:** Wait longer for DNS propagation (up to 48 hours)
- Check that CNAME file contains correct domain
- Verify DNS records in domain registrar

### Issue: Images not showing
- **Solution:** Make sure image files are committed to Git
- Check image paths are correct (case-sensitive)
- Replace placeholder images with actual images

### Issue: 404 errors
- **Solution:** Ensure all HTML files are in the correct folders
- Check that file names match links in HTML

### Issue: Custom domain not working
- **Solution:** Verify DNS records are correct
- Use DNS checker tools: https://dnschecker.org
- Contact domain registrar support if needed

## Adding Your Logo

1. Replace `images/logo.svg` with your actual logo
2. Recommended: PNG with transparent background
3. Size: 200x200 pixels
4. Commit and push:

```powershell
git add images/logo.png
git commit -m "Add company logo"
git push
```

## Adding Product Images

1. Save images in `images/products/` folder
2. Name them: `product-01.jpg`, `product-02.jpg`, etc.
3. Update HTML files to use correct image names
4. Commit and push

## Testing Checklist

Before going live, test:
- ✅ All navigation links work
- ✅ Mobile responsive design
- ✅ Contact form validation
- ✅ All 21 product pages load
- ✅ Images display correctly
- ✅ Footer links work
- ✅ Cross-browser compatibility (Chrome, Firefox, Safari, Edge)

## Performance Optimization

### Already included:
- Lightweight CSS (no frameworks needed)
- Minimal JavaScript
- Optimized HTML structure
- Mobile-first responsive design

### Recommendations:
1. Compress images before uploading (use TinyPNG.com)
2. Keep images under 200KB each
3. Use WebP format for better compression (optional)

## SEO Optimization

### Already included:
- Meta descriptions on all pages
- Semantic HTML structure
- Mobile-friendly design
- Fast loading times

### Next steps:
1. Submit sitemap to Google Search Console
2. Add Google Analytics (optional)
3. Register with Google My Business
4. Add structured data markup (optional)

## Security

- HTTPS is automatically enabled by GitHub Pages
- No server-side code = no server vulnerabilities
- Static files = very secure
- Regular updates via Git commits

## Support & Resources

- **GitHub Pages Documentation:** https://pages.github.com
- **Git Tutorial:** https://git-scm.com/docs/gittutorial
- **DNS Help:** Contact your domain registrar

## Backup

Your website is automatically backed up on GitHub. To download a backup:

1. Go to your GitHub repository
2. Click "Code" > "Download ZIP"
3. Save to a safe location

## Alternative: Quick Deploy Method

If you prefer not to use Git command line:

1. Download GitHub Desktop: https://desktop.github.com
2. Use the GUI to commit and push changes
3. Much easier for non-developers

---

## Quick Reference Commands

```powershell
# Check status
git status

# Add all changes
git add .

# Commit with message
git commit -m "Your message here"

# Push to GitHub
git push

# Pull latest changes
git pull

# View commit history
git log --oneline
```

---

**Need Help?** 
- GitHub Support: https://support.github.com
- Stack Overflow: https://stackoverflow.com/questions/tagged/github-pages

**Good luck with your website launch! 🚀**
