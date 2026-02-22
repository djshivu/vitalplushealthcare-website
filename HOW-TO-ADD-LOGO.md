# 🎨 HOW TO ADD YOUR LOGO

## Quick Guide: Adding Your Vital Pulse Healthcare Logo

---

## 📍 Where to Add Your Logo

Your logo file should go here:
**C:\vitalplushealthcare-website\images\**

---

## 📋 Step-by-Step Instructions

### Option 1: Replace the Placeholder (Recommended)

1. **Locate your logo file** on your computer
2. **Rename it** to either:
   - `logo.png` (if it's a PNG file)
   - `logo.svg` (if it's an SVG file)
   - `logo.jpg` (if it's a JPG file)
3. **Copy or move** the file to:
   - `C:\vitalplushealthcare-website\images\`
4. **Replace** the existing `logo.svg` file
5. **Done!** Your logo will now appear throughout the website

### Option 2: Use a Different Name

If your logo has a different name:

1. Copy your logo to `C:\vitalplushealthcare-website\images\`
2. Open each HTML file and update the logo reference
3. Find: `<img src="images/logo.svg"`
4. Replace with: `<img src="images/YOUR-LOGO-NAME.png"`

---

## ✅ Logo Specifications

### Recommended Format:
- **PNG** with transparent background (best option)
- **SVG** for scalable vector graphics
- **JPG** also works but no transparency

### Recommended Size:
- **200 x 200 pixels** (or larger, will auto-scale)
- **Square or horizontal** orientation works best
- **Under 200KB** file size

### Quality:
- High resolution for crisp display
- Clean, professional design
- Matches your brand colors

---

## 🔍 Where Your Logo Appears

Your logo will automatically appear in:
1. **Header** (top of every page)
2. **Footer** (bottom of every page)
3. **Browser Tab** (favicon)

---

## 🎨 You Already Have a Logo!

I've created a placeholder logo for you based on the Vital Pulse Healthcare design:
- **Location:** `C:\vitalplushealthcare-website\images\logo.svg`
- **Design:** Heart with leaf (healthcare symbol)
- **Colors:** Orange and green

**You can use this temporarily or replace it with your actual logo.**

---

## 📝 Files to Update (if changing logo format)

If you want to use a different image format, update these files:

### Main Pages:
- `index.html`
- `about.html`
- `products.html`
- `contact.html`

### Product Pages:
- All files in `products/` folder (21 files)

### What to Change:
Find all instances of:
```html
<img src="images/logo.svg"
or
<img src="../images/logo.svg"
```

Replace with your logo filename:
```html
<img src="images/your-logo.png"
or
<img src="../images/your-logo.png"
```

---

## 🛠️ Quick Update Script (PowerShell)

If you need to update all files at once:

```powershell
cd C:\vitalplushealthcare-website

# For main pages
(Get-Content index.html) -replace 'logo.svg', 'your-logo.png' | Set-Content index.html
(Get-Content about.html) -replace 'logo.svg', 'your-logo.png' | Set-Content about.html
(Get-Content products.html) -replace 'logo.svg', 'your-logo.png' | Set-Content products.html
(Get-Content contact.html) -replace 'logo.svg', 'your-logo.png' | Set-Content contact.html

# For product pages
Get-ChildItem products\*.html | ForEach-Object {
    (Get-Content $_.FullName) -replace 'logo.svg', 'your-logo.png' | Set-Content $_.FullName
}
```

---

## ✨ Tips for Best Results

1. **Use PNG with transparent background** - Looks best on all backgrounds
2. **Keep it simple** - Logo should be clear and recognizable
3. **Test it** - View on both desktop and mobile
4. **Optimize file size** - Use tools like TinyPNG.com to compress
5. **Backup original** - Keep a copy of your original logo file

---

## 🎯 After Adding Your Logo

1. **Test locally:**
   - Double-click `OPEN-WEBSITE.bat`
   - Or open `index.html` in your browser
   - Check that logo appears correctly

2. **Check all pages:**
   - Home page
   - About Us
   - Products
   - Contact
   - At least one product page

3. **Test mobile view:**
   - Resize browser window
   - Logo should scale appropriately

4. **Deploy:**
   - Once satisfied, push to GitHub
   - Your logo will appear on the live site

---

## 📞 Need Help?

### Logo looks blurry?
- Use a higher resolution image
- Recommended: at least 200x200px

### Logo is too big/small?
- Edit `css/style.css`
- Find `.logo img` section
- Adjust `width` and `height` values

### Logo has white background?
- Use PNG with transparent background
- Or edit the image to remove background

---

## 🎉 You're All Set!

Once you add your logo:
1. ✅ It appears throughout the site
2. ✅ Automatically scales for mobile
3. ✅ Shows in browser tab
4. ✅ Professional appearance

---

**Ready to add your logo?**

1. Navigate to: `C:\vitalplushealthcare-website\images\`
2. Add your logo file
3. Name it: `logo.png` (or update references)
4. Test by opening `index.html`
5. Deploy to make it live!

---

**Note:** The current placeholder logo is professional and can be used as a temporary solution until you have your final logo ready.
