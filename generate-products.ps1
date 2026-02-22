# PowerShell script to generate all 21 product pages
# This script creates product pages 02 through 21

$template = @'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Product {NUM} - Quality healthcare product from Vital Pulse Healthcare">
    <title>Product {NUM} - Vital Pulse Healthcare</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="icon" type="image/png" href="../images/logo.png">
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="container">
            <div class="nav-wrapper">
                <div class="logo">
                    <a href="../index.html">
                        <img src="../images/logo.png" alt="Vital Pulse Healthcare Logo">
                        <span class="logo-text">Vital Pulse Healthcare</span>
                    </a>
                </div>
                <button class="mobile-menu-toggle" id="mobileMenuToggle" aria-label="Toggle menu">
                    <span></span>
                    <span></span>
                    <span></span>
                </button>
                <nav class="main-nav" id="mainNav">
                    <ul>
                        <li><a href="../index.html">Home</a></li>
                        <li><a href="../about.html">About Us</a></li>
                        <li><a href="../products.html" class="active">Products</a></li>
                        <li><a href="../contact.html">Contact Us</a></li>
                    </ul>
                </nav>
            </div>
        </div>
    </header>

    <!-- Page Header -->
    <section class="page-header">
        <div class="container">
            <h1>Product {NUM}</h1>
            <p>High-Quality Healthcare Solution</p>
        </div>
    </section>

    <!-- Product Detail -->
    <section class="product-detail">
        <div class="container">
            <a href="../products.html" class="back-link">← Back to Products</a>

            <div class="product-detail-grid">
                <div class="product-detail-image">
                    <img src="../images/products/product-placeholder.jpg" alt="Product {NUM}">
                </div>

                <div class="product-detail-info">
                    <h1>Product {NUM}</h1>
                    <p>This is a placeholder for Product {NUM}. Replace this content with detailed information about your healthcare product, including its benefits, uses, and why customers should choose this product.</p>
                    <p>Add comprehensive product descriptions, usage instructions, and any relevant medical or safety information here.</p>

                    <div class="product-features">
                        <h2>Key Features</h2>
                        <ul>
                            <li>High-quality ingredients and materials</li>
                            <li>Tested and certified for safety</li>
                            <li>Easy to use and store</li>
                            <li>Suitable for daily use</li>
                            <li>FDA approved and compliant</li>
                        </ul>
                    </div>

                    <a href="../contact.html" class="btn btn-primary">Contact Us for More Info</a>
                </div>
            </div>

            <div class="product-specifications">
                <h2>Product Specifications</h2>
                <ul>
                    <li><strong>Product Code:</strong> VPHC-{CODE}</li>
                    <li><strong>Category:</strong> Healthcare Products</li>
                    <li><strong>Usage:</strong> As directed by healthcare professional</li>
                    <li><strong>Storage:</strong> Store in cool, dry place</li>
                    <li><strong>Shelf Life:</strong> 24 months from manufacturing date</li>
                </ul>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-grid">
                <div class="footer-column">
                    <div class="footer-logo">
                        <img src="../images/logo.png" alt="Vital Pulse Healthcare">
                        <span>Vital Pulse Healthcare</span>
                    </div>
                    <p>Your trusted partner for quality healthcare products and wellness solutions.</p>
                </div>
                <div class="footer-column">
                    <h4>Quick Links</h4>
                    <ul>
                        <li><a href="../index.html">Home</a></li>
                        <li><a href="../about.html">About Us</a></li>
                        <li><a href="../products.html">Products</a></li>
                        <li><a href="../contact.html">Contact Us</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h4>Contact Info</h4>
                    <ul>
                        <li>📧 info@vitalplushealthcare.com</li>
                        <li>📞 +1 (555) 123-4567</li>
                        <li>📍 123 Healthcare Ave, Medical District</li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h4>Follow Us</h4>
                    <div class="social-links">
                        <a href="#" aria-label="Facebook">Facebook</a>
                        <a href="#" aria-label="Twitter">Twitter</a>
                        <a href="#" aria-label="LinkedIn">LinkedIn</a>
                        <a href="#" aria-label="Instagram">Instagram</a>
                    </div>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2026 Vital Pulse Healthcare. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script src="../js/script.js"></script>
</body>
</html>
'@

# Generate product pages 02 through 21
for ($i = 2; $i -le 21; $i++) {
    $num = $i.ToString("00")
    $code = $i.ToString("000")
    $content = $template -replace '\{NUM\}', $i -replace '\{CODE\}', $code
    $filename = "C:\vitalplushealthcare-website\products\product-$num.html"
    $content | Out-File -FilePath $filename -Encoding UTF8
    Write-Host "Created: product-$num.html"
}

Write-Host "`nAll 21 product pages created successfully!" -ForegroundColor Green
