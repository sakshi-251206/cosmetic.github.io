<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>NB Beauty Store</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', Arial, sans-serif;
        }

        body {
            background-color: #000;
            color: #fff;
        }

        /* ================= NAVBAR ================= */
        .navbar {
            position: fixed;
            top: 0;
            width: 100%;
            background: #000;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 60px;
            z-index: 1000;
        }

        .logo {
            font-size: 28px;
            letter-spacing: 3px;
            font-weight: bold;
        }

        .menu a {
            text-decoration: none;
            color: white;
            margin-left: 25px;
            font-size: 16px;
            transition: color 0.3s;
        }

        .menu a:hover {
            color: #e60023;
        }

        /* ================= HERO SECTION ================= */
        .hero {
            height: 100vh;
            background: 
                linear-gradient(to right, rgba(0,0,0,0.8), rgba(0,0,0,0.2)),
                url("https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9");
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            padding-left: 80px;
        }

        .hero-content {
            max-width: 600px;
        }

        .hero-content h1 {
            font-size: 60px;
            line-height: 1.2;
            margin-bottom: 20px;
        }

        .hero-content span {
            color: #e60023;
        }

        .hero-content p {
            font-size: 18px;
            margin-bottom: 30px;
            color: #ddd;
        }

        .hero-buttons a {
            text-decoration: none;
            padding: 14px 30px;
            margin-right: 15px;
            border-radius: 30px;
            font-size: 16px;
            transition: 0.3s;
            cursor: pointer;
        }

        .btn-primary {
            background: #e60023;
            color: white;
        }

        .btn-primary:hover {
            background: #b3001b;
        }

        .btn-secondary {
            border: 2px solid white;
            color: white;
        }

        .btn-secondary:hover {
            background: white;
            color: black;
        }

        /* ================= BEAUTY SECTION ================= */
        .beauty-section {
            background: #fff;
            padding: 80px 60px;
            color: #000;
        }

        .beauty-header {
            text-align: center;
            margin-bottom: 50px;
        }

        .beauty-header a {
            text-decoration: none;
            color: #555;
            font-size: 18px;
            margin: 0 25px;
            padding-bottom: 8px;
            border-bottom: 2px solid transparent;
            letter-spacing: 2px;
            cursor: pointer;
        }

        .beauty-header a.active {
            color: #000;
            border-bottom: 2px solid #000;
        }

        .beauty-cards {
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
            justify-content: space-between;
        }

        .beauty-card {
            flex: 0 1 calc(33.333% - 20px);
            box-sizing: border-box;
            border: 1px solid #ddd;
            text-align: center;
            padding: 15px;
            transition: 0.3s;
        }

        .beauty-card img {
            width: 100%;
            height: 350px;
            object-fit: cover;
            transition: transform 0.3s;
        }

        .beauty-card h3 {
            font-size: 16px;
            margin: 18px 0 10px;
            letter-spacing: 1px;
        }

        .beauty-card p {
            font-size: 14px;
            color: #555;
            margin-bottom: 20px;
        }

        .read-btn {
            text-decoration: none;
            border: 1px solid #000;
            padding: 8px 20px;
            font-size: 14px;
            color: #000;
            transition: 0.3s;
        }

        .read-btn:hover {
            background: #000;
            color: #fff;
        }

        /* Hover Effects */
        /* Container for all cards */
.beauty-cards {
    display: flex;
    flex-wrap: wrap;  /* wrap cards to new row */
    gap: 30px;
    justify-content: space-between;
}

/* Card styling for all sections */
.beauty-card {
    flex: 0 1 calc(33.333% - 20px); /* 3 cards per row */
    box-sizing: border-box;
    border: 1px solid #ddd;
    text-align: center;
    padding: 15px;
    background: #fff; /* optional */
    transition: 0.3s;
}

/* Card images */
.beauty-card img {
    width: 100%;
    height: 350px;
    object-fit: cover;
    transition: transform 0.3s;
}

/* Card hover effect */
.beauty-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 12px 20px rgba(0,0,0,0.2);
}

.beauty-card:hover img {
    transform: scale(1.05);
}

/* Responsive adjustments */
@media (max-width: 1000px) {
    .beauty-card { flex: 0 1 calc(50% - 20px); } /* 2 cards per row */
}

@media (max-width: 700px) {
    .beauty-card { flex: 0 1 100%; } /* 1 card per row */
}


        /* Sections for JS Tab */
        .section { display: none; }
        .section.active { display: block; }
    </style>
</head>
<body>

<!-- NAVBAR (UNCHANGED) -->
<div class="navbar">
    <div class="logo">NB BEAUTY</div>
    <div class="menu">
        <a href="products.jsp">Products</a>
        <a href="offer.jsp">Offers</a>
        <a href="reviews.jsp">Reviews</a>
        <a href="aboutuss.jsp">About</a>
        <a href="contactuss.jsp">Contact</a>
    </div>
</div>

<!-- HERO SECTION -->
<section class="hero">
    <div class="hero-content">
        <h1>THIS TIME<br><span>BEAUTY MEANS CONFIDENCE</span></h1>
        <p>Discover premium beauty and skincare products crafted to enhance your natural glow.</p>
        <div class="hero-buttons">
    <a class="btn-primary" href="products.jsp">Shop Now</a>
    <a class="btn-secondary" href="offer.jsp">Explore Offers</a>
</div>

    </div>
</section>

<!-- TAB SECTIONS -->
<section id="makeup" class="beauty-section section active">
    <div class="beauty-header">
        <a class="active" onclick="showSection('makeup')">MAKEUP</a>
        <a onclick="showSection('skincare')">SKINCARE</a>
        <a onclick="showSection('trends')">TRENDS</a>
    </div>
    <div class="beauty-cards">
        <div class="beauty-card">
            <img src="assets/images/image1.jpg" alt="Product Image">
            <h3>THE PERFECT DATE NIGHT MAKEUP</h3>
            <p>Rose-Inspired Glam for a Perfect Date Night</p>
            <a href="makeup.jsp?id=1" class="read-btn">READ MORE</a>
        </div>
        <div class="beauty-card">
            <img src="assets/images/image2.jpg" alt="Product Image">
            <h3>DEWY GLOW FOUNDATION</h3>
            <p>Lightweight foundation for a radiant finish</p>
            <a href="makeup.jsp?id=2" class="read-btn">READ MORE</a>
            
        </div>
        <div class="beauty-card">
            <img src="assets/images/image3.jpg" alt="Product Image">
            <h3>CLASSIC RED LIPSTICK</h3>
            <p>Bold red lips that suit every skin tone</p>
            <a href="makeup.jsp?id=3" class="read-btn">READ MORE</a>
        </div>
         <div class="beauty-card">
            <img src="assets/images/image4.jpg" alt="Product Image">
            <h3>CLASSIC EYESHADOW PALETTE</h3>
    <p>Neutral and shimmer shades perfect for every occasion</p>
            <a href="makeup.jsp?id=4" class="read-btn">READ MORE</a>
        </div>
         <div class="beauty-card">
            <img src="assets/images/image5.jpg" alt="Product Image">
            <h3>LONG-LASTING MASCARA</h3>
    <p>Volumizing and lengthening mascara for bold lashes</p>
            <a href="makeup.jsp?id=5" class="read-btn">READ MORE</a>
        </div>
         <div class="beauty-card">
            <img src="assets/images/image6" alt="Product Image">
            <h3>MATTE BLUSH</h3>
    <p>Soft pink blush for a natural glow</p>
            <a href="makeup.jsp?id=6" class="read-btn">READ MORE</a>
        </div>
         <div class="beauty-card">
            <img src="assets/images/image7.jpg" alt="Product Image">
            <h3>BRONZE GLOW</h3>
    <p>Creamy bronzer for a sun-kissed look</p>
            <a href="makeup.jsp?id=7" class="read-btn">READ MORE</a>
        </div>
         <div class="beauty-card">
            <img src="assets/images/image8" alt="Product Image">
            <h3>MAKEUP PRIMER</h3>
    <p>Hydrating primer for a smooth foundation base</p>
            <a href="makeup.jsp?id=8" class="read-btn">READ MORE</a>
        </div>
         <div class="beauty-card">
            <img src="assets/images/image9.jpg" alt="Product Image">
            <h3>LIP GLOSS COLLECTION</h3>
    <p>Shimmer and matte lip glosses for every look</p>
            <a href="makeup.jsp?id=9" class="read-btn">READ MORE</a>
        </div>
    </div>
</section>
<section id="skincare" class="beauty-section section">
    <div class="beauty-header">
        <a onclick="showSection('makeup')">MAKEUP</a>
        <a class="active" onclick="showSection('skincare')">SKINCARE</a>
        <a onclick="showSection('trends')">TRENDS</a>
    </div>
    <div class="beauty-cards">
        <div class="beauty-card">
           <img src="assets/images/skincare/image1" alt="Product Image">
            <h3>Hydrating Face Cream</h3>
            <p>Perfect for dry skin</p>
             <a href="skincare.jsp?id=1" class="read-btn">READ MORE</a>
        </div>

        <div class="beauty-card">
            <img src="assets/images/skincare/image2" alt="Vitamin C Serum">
            <h3>Vitamin C Serum</h3>
            <p>Brightens & repairs skin</p>
           <a href="skincare.jsp?id=2" class="read-btn">READ MORE</a>
        </div>

        <div class="beauty-card">
            <img src="assets/images/skincare/image3" alt="Gentle Face Wash">
            <h3>Gentle Face Wash</h3>
            <p>Suitable for all skin types</p>
            <a href="skincare.jsp?id=3" class="read-btn">READ MORE</a>
        </div>

        <div class="beauty-card">
            <img src="assets/images/skincare/image4" alt="Moisturizing Hand Cream">
            <h3>Moisturizing Hand Cream</h3>
            <p>Softens and hydrates hands</p>
            <a href="skincare.jsp?id=4" class="read-btn">READ MORE</a>
        </div>

        <div class="beauty-card">
            <img src="assets/images/skincare/image5" alt="Hydrating Lip Balm">
            <h3>Hydrating Lip Balm</h3>
            <p>Softens and nourishes lips</p>
          <a href="skincare.jsp?id=5" class="read-btn">READ MORE</a>
        </div>

        <div class="beauty-card">
            <img src="assets/images/skincare/image6" alt="Eye Gel">
            <h3>Eye Gel</h3>
            <p>Reduces puffiness and dark circles</p>
           <a href="skincare.jsp?id=6" class="read-btn">READ MORE</a>
        </div>
    </div>
</section>


<section id="trends" class="beauty-section section">
    <div class="beauty-header">
        <a onclick="showSection('makeup')">MAKEUP</a>
        <a onclick="showSection('skincare')">SKINCARE</a>
        <a class="active" onclick="showSection('trends')">TRENDS</a>
    </div>
    <div class="beauty-cards">
        <div class="beauty-card">
            <img src="assets/images/trends/image1.jpg" alt="Rose Gold Highlighter">
            <h3>Rose Gold Highlighter</h3>
            <p>Adds a soft glow for a romantic look</p>
           <a href="trends.jsp?id=1" class="read-btn">Read More</a>
        </div>

        <div class="beauty-card">
            <img src="assets/images/trends/image2.jpg" alt="Natural Foundation">
            <h3>Natural Foundation</h3>
            <p>Minimal coverage for a flawless look</p>
            <a href="trends.jsp?id=2" class="read-btn">Read More</a>
        </div>

        <div class="beauty-card">
            <img src="assets/images/trends/image3.jpg" alt="Glass Skin Serum">
            <h3>Glass Skin Serum</h3>
            <p>Hydrates and brightens for a radiant finish</p>
            <a href="trends.jsp?id=3" class="read-btn">Read More</a>
        </div>

        <div class="beauty-card">
            <img src="assets/images/trends/image4.jpg" alt="Matte Lipstick">
            <h3>Matte Lipstick</h3>
            <p>Bold color that lasts all day</p>
            <a href="trends.jsp?id=4" class="read-btn">Read More</a>
        </div>

        <div class="beauty-card">
            <img src="assets/images/trends/image5.jpg" alt="Hydrating Sheet Mask">
            <h3>Hydrating Sheet Mask</h3>
            <p>Instant moisture and skin refresh</p>
            <a href="trends.jsp?id=5" class="read-btn">Read More</a>
        </div>

        <div class="beauty-card">
            <img src="assets/images/trends/image6.jpg" alt="Eyebrow Gel">
            <h3>Eyebrow Gel</h3>
            <p>Shapes and holds brows perfectly</p>
            <a href="trends.jsp?id=6" class="read-btn">Read More</a>
        </div>
    </div>
</section>

<!-- FOOTER -->
<footer style="background:#111; text-align:center; padding:30px; color:#aaa;">
    <div class="social-icons">
        <a href="#"><i class="fab fa-facebook-f" style="color:white; margin:0 12px;"></i></a>
        <a href="#"><i class="fab fa-instagram" style="color:white; margin:0 12px;"></i></a>
        <a href="#"><i class="fab fa-twitter" style="color:white; margin:0 12px;"></i></a>
        <a href="#"><i class="fab fa-whatsapp" style="color:white; margin:0 12px;"></i></a>
    </div>
    <p>© 2025 NB Beauty Store | Beauty Product Management System</p>
</footer>

<script>
    function showSection(sectionId) {
        const sections = ['makeup','skincare','trends'];
        sections.forEach(id => document.getElementById(id).classList.remove('active'));
        document.getElementById(sectionId).classList.add('active');
    }
</script>

</body>
</html>
