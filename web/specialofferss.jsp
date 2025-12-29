<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Radiant You - Special Offers</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f8f8;
            color: #333;
        }

        header {
            background-color: #ec407a;
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 2em;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.3);
        }

        .intro-text {
            text-align: center;
            margin-top: 20px;
            font-size: 1.2em;
            color: #555;
            padding: 10px;
        }

        .menu-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 30px;
            padding: 20px;
        }

        .menu-item {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.1);
            width: 300px;
            text-align: center;
            padding: 15px;
            transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
        }

        .menu-item:hover {
            transform: translateY(-10px);
            box-shadow: 0px 12px 24px rgba(0, 0, 0, 0.2);
        }

        .menu-item img {
            width: 80%;
            height: auto;
            border-radius: 8px;
            margin-bottom: 15px;
        }

        .menu-item h2 {
            font-size: 1.6em;
            color: #ec407a;
            margin-top: 0;
        }

        .menu-item p {
            color: #555;
            font-size: 1.1em;
            margin-bottom: 10px;
        }

        .menu-item .price {
            font-size: 1.2em;
            font-weight: bold;
            color: #d81b60;
        }

        .menu-item .offer-number {
            background-color: #ff69b4;
            color: white;
            font-weight: bold;
            padding: 5px 10px;
            border-radius: 5px;
            margin-top: 10px;
            display: inline-block;
        }

        .cta-button {
            background-color: #ec407a;
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 1.2em;
            border-radius: 5px;
            cursor: pointer;
            text-align: center;
            transition: background-color 0.3s ease;
            margin-top: 10px;
        }

        .cta-button:hover {
            background-color: #d81b60;
        }
    </style>
</head>
<body>
    <header>
        Radiant You - Special Offers
    </header>

    <div class="intro-text">
        Grab these exclusive offers on your favorite skincare and beauty products. Limited time only!
    </div>

    <div class="menu-container">
       
        <div class="menu-item">
            <img src="https://m.media-amazon.com/images/I/51whWS0xHkL._AC_UF1000,1000_QL80_.jpg" alt="Lipstick">
            <h2>Lipstick</h2>
            <p>Get your favorite matte lipstick at a special price!</p>
            <p class="price">₹399</p>
            <div class="offer-number">Offer 1</div>
           <button class="cta-button" onclick="location.href='order.jsp'">Buy Now</button>
        </div>

        <div class="menu-item">
            <img src="https://m.media-amazon.com/images/I/61nRLuPq3VL.jpg" alt="Foundation">
            <h2>Foundation</h2>
            <p>Full coverage foundation at a discounted price for a flawless look.</p>
            <p class="price">₹799</p>
             <div class="offer-number">Offer 2</div>
            <button class="cta-button" onclick="location.href='order.jsp'">Buy Now</button>
        </div>

        <div class="menu-item">
            
            <img src="https://rukminim2.flixcart.com/image/850/1000/xif0q/mascara/2/2/j/8-new-high-volume-mascara-for-eye-lashes-seung-original-imagpzhaysggsxgk.jpeg?q=20&crop=false" alt="Mascara">
            <h2>Mascara</h2>
            <p>Exclusive offer on waterproof volumizing mascara for bold, long lashes.</p>
            <p class="price">₹599</p>
              <div class="offer-number">Offer 3</div>
            <button class="cta-button" onclick="location.href='order.jsp'">Buy Now</button>
        </div>

        <div class="menu-item">
            <img src="https://www.reneecosmetics.in/cdn/shop/files/Pointy-End-Sketch-Pen-Eyeliner_SAPPHIRE_03.jpg?v=1720618466" alt="Eyeliner">
            <h2>Eyeliner</h2>
            <p>Limited-time offer on smudge-proof eyeliner for perfect precision.</p>
            <p class="price">₹249</p>
            <div class="offer-number">Offer 4</div>
          <button class="cta-button" onclick="location.href='order.jsp'">Buy Now</button>
        </div>

        <div class="menu-item">
           
            <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRoy8yIs_s63GNroECbvGOmxW0ItQz5OBdfPQ&s" alt="Blush">
            <h2>Blush</h2>
            <p>Highlight your cheeks with our special glow blush powder.</p>
            <p class="price">₹499</p>
            <div class="offer-number">Offer 5</div>
            <button class="cta-button" onclick="location.href='order.jsp'">Buy Now</button>
        </div>
     
    </div>

</body>
</html>
