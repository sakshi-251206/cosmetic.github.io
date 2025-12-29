<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products | NB Beauty</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #fff;
            color: #000;
        }

        /* HEADER */
        .header {
            background: #000;
            color: #fff;
            padding: 20px;
            text-align: center;
            font-size: 28px;
            letter-spacing: 2px;
        }

        /* SECTION TITLE */
        .section-title {
            text-align: center;
            margin-top: 50px;
            font-size: 24px;
            letter-spacing: 1px;
        }

        /* PRODUCT GRID */
        .products {
    display: grid;
    grid-template-columns: repeat(4, 1fr); /* 4 columns */
    gap: 30px;
    padding: 40px 60px;
}


        .card {
            border: 1px solid #ddd;
            padding: 15px;
            text-align: center;
            transition: 0.3s;
        }

        .card:hover {
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
        }

        .card img {
            width: 100%;
            height: 260px;
            object-fit: cover;
        }

        .card h3 {
            margin: 15px 0 5px;
            font-size: 18px;
        }

        .card p {
            font-size: 14px;
            color: #555;
        }

        .price {
            color: #e60023;
            font-weight: bold;
            margin: 10px 0;
            font-size: 16px;
        }

        .btn {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 22px;
            border: 1px solid #000;
            text-decoration: none;
            color: #000;
            transition: 0.3s;
        }

        .btn:hover {
            background: #000;
            color: #fff;
        }

        /* FOOTER */
        footer {
            background: #111;
            text-align: center;
            padding: 20px;
            color: #aaa;
            font-size: 14px;
        }
        @media (max-width: 1024px) {
    .products {
        grid-template-columns: repeat(2, 1fr); /* 2 columns on tablets */
    }
}

@media (max-width: 600px) {
    .products {
        grid-template-columns: 1fr; /* 1 column on mobile */
    }
}

    </style>
</head>

<body>

<!-- HEADER -->
<div class="header">OUR BEAUTY PRODUCTS</div>
<!-- MAKEUP PRODUCTS -->
<!--<div class="section-title">MAKEUP PRODUCTS</div>-->
<div class="products">

    <div class="card">
       <img src="assets/images/product/im1.jpg" alt="Product 1" width="200" height="200">
        <h3>Lipstick / Lip Gloss / Lip Balm</h3>
        <p>Adds color, shine, and hydration to lips.</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>

    <div class="card">
        <img src="assets/images/product/im2.jpg" alt="Product 1" width="200" height="200">
        <h3>Blush / Highlighter</h3>
        <p>Adds color and glow to cheeks and high points of the face.</p>
        <div class="price">₹549</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
     <div class="card">
        <img src="assets/images/product/im3.jpg" alt="Product 1" width="200" height="200">
        <h3>Makeup Remover</h3>
        <p>Removes makeup gently without harming the skin.</p>
        <div class="price">₹899</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    <div class="card">
        <img src="assets/images/product/im4.jpg" alt="Product 1" width="200" height="200">
        <h3>Eyeshadow –</h3>
        <p>Adds color and depth to eyelids</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    <div class="card">
        <<img src="assets/images/product/im5.jpg" alt="Product 1" width="200" height="200">
        <h3>Face Contour Kit</h3>
        <p>Defines facial features using highlights and shadows.</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    
    <div class="card">
       <img src="assets/images/product/im6.jpg" alt="Product 1" width="200" height="200">
        <h3>Face Cleanser / Face Wash</h3>
        <p>Cleans dirt, oil, and impurities from the skin</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    <div class="card">
       <img src="assets/images/product/im7" alt="Product 1" width="200" height="200">
        <h3>Toner</h3>
        <p>Balances skin pH and tightens pores.</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    <div class="card">
       <img src="assets/images/product/im8" alt="Product 1" width="200" height="200">
        <h3>Makeup Brushes / Sponges</h3>
        <p>Tools to apply and blend makeup perfectly.</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>


</div>

<!-- SKINCARE PRODUCTS -->
<!--<div class="section-title">SKINCARE PRODUCTS</div>-->
<div class="products">

    <div class="card">
        <img src="assets/images/product/im9" alt="Product 1" width="200" height="200">
        <h3>Compact Powder</h3>
        <p>Provides lightweight coverage and reduces shine.</p>
        <div class="price">₹499</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    <div class="card">
        <img src="assets/images/product/im10" alt="Product 1" width="200" height="200">
        <h3>Mascara</h3>
        <p>Lengthens, thickens, and darkens eyelashes.</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>

    <div class="card">
       <img src="assets/images/product/im11" alt="Product 1" width="200" height="200">
        <h3>Exfoliating Scrub / Face Peel</h3>
        <p>Removes dead skin cells for a smoother complexion.</p>
        <div class="price">₹699</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    <div class="card">
       <img src="assets/images/product/im12" alt="Product 1" width="200" height="200"> 
       <h3>Acne Treatment / Spot Treatment</h3>
        <p>Targets pimples and reduces inflammation.</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>

    <div class="card">
       <img src="assets/images/product/im13" alt="Product 1" width="200" height="200"> 
        <h3>Shampoo</h3>
        <p>Cleans hair and scalp.</p>
        <div class="price">₹299</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    <div class="card">
         <img src="assets/images/product/im14.jpg" alt="Product 1" width="200" height="200"> 
        <h3>Hair Color / Hair Dye</h3>
        <p>Changes hair color and adds shine.</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    <div class="card">
         <img src="assets/images/product/im17" alt="Product 1" width="200" height="200"> 
        <h3>Setting Powder</h3>
        <p>Sets makeup and reduces shine for a long-lasting finish.</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    <div class="card">
         <img src="assets/images/product/im16" alt="Product 1" width="200" height="200"> 
        <h3>Hair Serum / Hair Cream</h3>
        <p>Smoothens hair and reduces frizz.</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>

</div>



<!-- TRENDING PRODUCTS -->
<!--<div class="section-title">TRENDING PRODUCTS</div>-->
<div class="products">

    <div class="card">
         <img src="assets/images/product/im18" alt="Product 1" width="200" height="200"> 
        <h3>BB Cream / CC Cream</h3>
        <p>Lightweight coverage with skincare benefits.</p>
        <div class="price">₹899</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
     <div class="card">
      <img src="assets/images/product/im19.jpg" alt="Product 1" width="200" height="200"> 
        <h3>Night Cream / Eye Cream</h3>
        <p>Repairs and nourishes skin overnight or under eyes.</p>
        <div class="price">₹899</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
    <div class="card">
        <img src="assets/images/product/im20" alt="Product 1" width="200" height="200"> 
        <h3>Face Mask / Sheet Mask / Peel-off Mask</h3>
        <p>Provides deep nourishment and treatment.</p>
        <div class="price">₹399</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>
     <div class="card">
        <img src="assets/images/product/im21" alt="Product 1" width="200" height="200"> 
        <h3>Deodorant / Perfume / Body Spra</h3>
        <p>Controls body odor and adds fragrance.</p>
        <div class="price">₹899</div>
        <a href="order.jsp" class="btn">Buy Now</a>
    </div>

   


</div>

<!-- FOOTER -->
<footer>
    © 2025 NB Beauty Store | Product Page
</footer>

</body>
</html>
