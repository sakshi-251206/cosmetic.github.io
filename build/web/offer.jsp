<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Special Offers | NB Beauty</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: 'Montserrat', Arial, sans-serif;
            background: #fefefe;
            color: #333;
        }

        /* HEADER */
        .header {
            background: #e60023;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .header h1 {
            color: #fff;
            font-size: 28px;
            letter-spacing: 2px;
        }

        /* SECTION TITLE */
        .section-title {
            text-align: center;
            margin: 50px 0 20px;
            font-size: 26px;
            letter-spacing: 1px;
            color: #e60023;
            font-weight: 600;
        }

        /* OFFER GRID */
        .offers {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 30px;
            padding: 40px 60px;
        }

        .offer-card {
            border-radius: 12px;
            overflow: hidden;
            background: #fff;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: 0.4s;
            position: relative;
        }

        .offer-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.2);
        }

        .offer-card img {
            width: 100%;
            height: 260px;
            object-fit: cover;
        }

        .offer-card h3 {
            margin: 15px 0 10px;
            font-size: 20px;
            color: #222;
        }

        .offer-card p {
            font-size: 14px;
            color: #555;
            padding: 0 10px;
        }

        .discount {
            color: #e60023;
            font-weight: 700;
            font-size: 18px;
            margin: 12px 0;
        }

        .btn {
            display: inline-block;
            margin: 12px 0 20px;
            padding: 10px 25px;
            border: 1px solid #e60023;
            border-radius: 25px;
            text-decoration: none;
            color: #e60023;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn:hover {
            background: #e60023;
            color: #fff;
        }

        /* BADGES */
        .offer-badge {
            position: absolute;
            top: 15px;
            left: 15px;
            background: #e60023;
            color: #fff;
            padding: 5px 12px;
            font-size: 12px;
            font-weight: 600;
            border-radius: 20px;
            /*background-color: black;*/
        }
/* BRAND LOGO GRID */
.brand-logos {
    display: grid;
    grid-template-columns: repeat(6, 1fr); /* 🔥 EXACTLY 6 PER ROW */
    gap: 40px;
    padding: 40px 60px;
    justify-items: center;
    margin-top: 50px;
    background-color: black;
}

/* BRAND CARD */
.brand-card {
    width: 200px;
    height: 250px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
  box-shadow: 0 0 0 0 white;

    transition: 0.4s;
    /*background-color: buttonface;*/
    /*background-color: black;*/
}

/* HOVER EFFECT */
.brand-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 12px 30px rgba(0,0,0,0.2);
}

/* LOGO IMAGE */
.brand-card img {
    width: 100%;
    height: 100%;
    object-fit: contain; /* keeps logo clear */
}


        /* FOOTER */
        footer {
            background: #111;
            color: #aaa;
            text-align: center;
            padding: 20px;
            font-size: 14px;
            margin-top: 50px;
        }
    </style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <h1>🔥 NB Beauty 🔥</h1>
</div>

<!-- OFFERS -->
<div class="section-title">SPECIAL OFFERS</div>
<div class="offers">

    <div class="offer-card">
        <div class="offer-badge">30% OFF</div>
        <img src="assets/images/offer/img1" alt="Skincare Combo">
        <h3>Skincare Combo</h3>
        <p>Face wash + Moisturizer + Serum</p>
        <a href="products.jsp" class="btn">Shop Now</a>
    </div>

    <div class="offer-card">
        <div class="offer-badge">25% OFF</div>
        <img src="assets/images/offer/img2" alt="Daily Care Products">
        <h3>Daily Care Products</h3>
        <p>Gentle & skin-friendly essentials</p>
        <a href="products.jsp" class="btn">Shop Now</a>
    </div>

    <div class="offer-card">
        <div class="offer-badge">Buy 1 Get 1</div>
        <img src="assets/images/offer/img3" alt="Makeup Essentials">
        <h3>Makeup Essentials</h3>
        <p>Lipstick, Blush & Compact</p>
        <a href="products.jsp" class="btn">Shop Now</a>
    </div>

    <div class="offer-card">
        <div class="offer-badge">Up to 40% OFF</div>
        <img src="assets/images/offer/im4" alt="Festive Glow Kit">
        <h3>Festive Glow Kit</h3>
        <p>Perfect look for celebrations</p>
        <a href="products.jsp" class="btn">Shop Now</a>
    </div>

</div>

<!-- BRAND LOGOS BELOW SHOP NOW BUTTONS -->
<div class="section-title">Our Featured Brands</div>
<div class="brand-logos">
    <div class="brand-card"><img src="assets/images/offer/nykaa-logo" alt="Nykaa"></div>
    <div class="brand-card"><img src="assets/images/offer/lakme-logo2" alt="Lakmé"></div>
    <div class="brand-card"><img src="assets/images/offer/Maybelline-logo" alt="Maybelline"></div>
    <div class="brand-card"><img src="assets/images/offer/loreal-logo" alt="L'Oréal"></div>
    <div class="brand-card"><img src="assets/images/offer/sugar-logo" alt="SUGAR"></div>
    <div class="brand-card"><img src="assets/images/offer/biotique-logo" alt="Biotique"></div>
    <div class="brand-card"><img src="assets/images/offer/mcaffeine-logo.png" alt="mCaffeine"></div>
    <div class="brand-card"><img src="assets/images/offer/forest-logo.png" alt="Forest Essentials"></div>
    <div class="brand-card"><img src="assets/images/offer/benefit-logo.png" alt="Benefit"></div>
    <div class="brand-card"><img src="assets/images/offer/innisfree-logo.png" alt="Innisfree"></div>
    <div class="brand-card"><img src="assets/images/offer/mamaearth-logo.png" alt="Mamaearth"></div>
<div class="brand-card"><img src="assets/images/offer/wow-logo.png" alt="WOW Skin Science"></div>

</div>

<!-- FOOTER -->
<footer>
    © 2025 NB Beauty Store | Special Offers Page
</footer>

</body>
</html>
