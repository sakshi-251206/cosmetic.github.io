<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Makeup Trends | NB Beauty</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        /* ==========================
   GENERAL STYLES
========================== */
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background-color: #000;
    color: #fff;
}

/* HEADER */
.header {
    background: #000;
    color: #fff;
    padding: 25px;
    text-align: center;
    font-size: 32px;
    letter-spacing: 2px;
}

/* MAIN CONTENT WRAPPER */
.content {
    max-width: 1100px;
    margin: 60px auto;
    background: #0b0b0b;
    padding: 40px;
    border-radius: 18px;
    display: flex;
    gap: 40px;
    align-items: center;
}

/* IMAGE CARD (LEFT) */
.product-image {
    flex: 1;
    max-width: 480px;
    background: #fff;
    padding: 25px;
    border-radius: 18px;
    object-fit: contain;
    box-shadow: 0 10px 30px rgba(255,255,255,0.15);
}

/* PRODUCT DETAILS (RIGHT) */
.product-details {
    flex: 1;
}

/* TITLE */
.product-details h2 {
    font-size: 34px;
    color: #ff002f;
    margin-bottom: 10px;
}

/* DESCRIPTION */
.product-details p {
    font-size: 18px;
    color: #ccc;
    margin-bottom: 20px;
}

/* PRICE */
.price {
    font-size: 28px;
    font-weight: bold;
}

.old-price {
    font-size: 18px;
    color: #888;
    margin-left: 15px;
    text-decoration: line-through;
}

.discount {
    font-size: 16px;
    color: #00ff6a;
    margin-left: 10px;
}

/* QUANTITY */
.quantity {
    margin: 25px 0;
}

.quantity input {
    width: 70px;
    padding: 8px;
    border-radius: 6px;
    border: none;
    font-size: 16px;
    text-align: center;
}

/* BUTTONS */
.btn {
    display: inline-block;
    padding: 14px 30px;
    background: #ff002f;
    color: #fff;
    text-decoration: none;
    font-size: 16px;
    border-radius: 10px;
    margin-right: 12px;
    margin-top: 10px;
    transition: 0.3s;
}

.btn:hover {
    background: #fff;
    color: #ff002f;
}

/* OFFER BOX */
.offer-box {
    background: #1a1a1a;
    padding: 16px;
    border-radius: 10px;
    margin-top: 25px;
    font-size: 15px;
    color: #ddd;
}

/* FOOTER */
footer {
    text-align: center;
    background: #111;
    color: #aaa;
    padding: 30px;
    margin-top: 60px;
    font-size: 14px;
}

/* RESPONSIVE */
@media (max-width: 768px) {
    .content {
        flex-direction: column;
        padding: 30px;
    }

    .product-image {
        max-width: 100%;
    }

    .product-details h2 {
        font-size: 26px;
    }

    .price {
        font-size: 22px;
    }
}

    </style>
</head>
<body>

<!-- HEADER -->
<div class="header">TRENDS</div>

<%
    String id = request.getParameter("id");
%>

<div class="content">
<%
    if ("1".equals(id)) {
%>
    <img class="product-image" src="assets/images/trends/image1.jpg" alt="THE PERFECT DATE NIGHT MAKEUP">
    <div class="product-details">
        <h2>Rose Gold Highlighter</h2>
        <p>Adds a soft glow for a romantic look.</p>
        <div class="price">₹300 <span class="old-price">₹350</span> <span class="discount">10% Off</span></div>
        <div class="quantity">Quantity: <input type="number" value="1" min="1"></div>
        <a href="order.jsp" class="btn">Buy Now</a>
        <a href="home.jsp" class="btn">Back to Shop</a>
        <div class="offer-box"><strong>Available Offers:</strong><br>Get free gifts on orders above ₹1000. Extra 10% off on first purchase.</div>
    </div>
<%
    } else if ("2".equals(id)) {
%>
    <img class="product-image" src="assets/images/trends/image2.jpg" alt="DEWY GLOW FOUNDATION">
    <div class="product-details">
        <h2>Natural Foundation</h2>
        <p>Minimal coverage for a flawless look.</p>
        <div class="price">₹250 <span class="old-price">₹280</span> <span class="discount">10% Off</span></div>
        <div class="quantity">Quantity: <input type="number" value="1" min="1"></div>
        <a href="order.jsp" class="btn">Buy Now</a>
        <a href="home.jsp" class="btn">Back to Shop</a>
        <div class="offer-box"><strong>Available Offers:</strong><br>Extra 10% off on Charlotte Tilbury orders above ₹6000.</div>
    </div>
<%
    } else if ("3".equals(id)) {
%>
    <img class="product-image" src="assets/images/trends/image3.jpg" alt="CLASSIC RED LIPSTICK">
    <div class="product-details">
        <h2>Glass Skin Serum</h2>
        <p>Hydrates and brightens for a radiant finish.</p>
        <div class="price">₹120 <span class="old-price">₹150</span> <span class="discount">20% Off</span></div>
        <div class="quantity">Quantity: <input type="number" value="1" min="1"></div>
        <a href="order.jsp" class="btn">Buy Now</a>
        <a href="home.jsp" class="btn">Back to Shop</a>
        <div class="offer-box"><strong>Available Offers:</strong><br>Get free lipstick pouch on orders above ₹1000.</div>
    </div>
 <%
    } else if ("4".equals(id)) {
%>
    <img class="product-image" src="assets/images/trends/image4.jpg" alt="CLASSIC RED LIPSTICK">
    <div class="product-details">
        <h2>Matte Lipstick</h2>
        <p>Bold color that lasts all day.</p>
        <div class="price">₹1200 <span class="old-price">₹1500</span> <span class="discount">20% Off</span></div>
        <div class="quantity">Quantity: <input type="number" value="1" min="1"></div>
        <a href="order.jsp" class="btn">Buy Now</a>
        <a href="home.jsp" class="btn">Back to Shop</a>
        <div class="offer-box"><strong>Available Offers:</strong><br>Get free lipstick pouch on orders above ₹1000.</div>
    </div>
  
    <%
    } else if ("5".equals(id)) {
%>
    <img class="product-image" src="assets/images/trends/image5.jpg" alt="CLASSIC RED LIPSTICK">
    <div class="product-details">
        <h2>Hydrating Sheet Mask</h2>
        <p>Instant moisture and skin refresh.</p>
        <div class="price">₹170 <span class="old-price">₹150</span> <span class="discount">20% Off</span></div>
        <div class="quantity">Quantity: <input type="number" value="1" min="1"></div>
        <a href="order.jsp" class="btn">Buy Now</a>
        <a href="home.jsp" class="btn">Back to Shop</a>
        <div class="offer-box"><strong>Available Offers:</strong><br>Get free lipstick pouch on orders above ₹1000.</div>
    </div>
  <%
    } else if ("6".equals(id)) {
%>
    <img class="product-image" src="assets/images/trends/image6.jpg" alt="CLASSIC RED LIPSTICK">
    <div class="product-details">
        <h2>Eyebrow Gel</h2>
        <p>Shapes and holds brows perfectly.</p>
        <div class="price">₹160 <span class="old-price">₹1700</span> <span class="discount">20% Off</span></div>
        <div class="quantity">Quantity: <input type="number" value="1" min="1"></div>
        <a href="order.jsp" class="btn">Buy Now</a>
        <a href="home.jsp" class="btn">Back to Shop</a>
        <div class="offer-box"><strong>Available Offers:</strong><br>Get free lipstick pouch on orders above ₹1000.</div>
    </div>

<%
    } else {
%>
    <h2>Product Not Found</h2>
    <p>Sorry, the product you are looking for does not exist.</p>
    <a href="home.jsp" class="btn">Back to Shop</a>
<%
    }
%>
</div>

<!-- FOOTER -->
<footer>
    © 2025 NB Beauty Store | Makeup Page
</footer>

</body>
</html>
