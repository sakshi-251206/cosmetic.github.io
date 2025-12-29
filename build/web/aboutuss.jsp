<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - Beauty Product Management System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://static.vecteezy.com/system/resources/thumbnails/002/425/291/small/abstract-pink-gold-geometric-background-free-vector.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            margin: 0;
            padding: 0;
            height: 100vh;
            animation: backgroundAnimation 30s infinite linear;
        }

        @keyframes backgroundAnimation {
            0% {
                background-position: center;
            }
            50% {
                background-position: right;
            }
            100% {
                background-position: center;
            }
        }

     
        .navbar {
            background-color: rgba(255, 105, 180, 0.7); 
            overflow: hidden;
            display: flex;
            justify-content: center;
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 100;
        }

        .navbar a {
            text-decoration: none;
            color: white;
            padding: 16px 22px;
            font-family: 'Times New Roman', serif;
            display: block;
            text-align: center;
            transition: background-color 0.3s ease;
            font-size: 20px;
        }

        .navbar a:hover {
            background-color: #f5a9b8; 
        }

     
        .container {
            text-align: center;
            margin-top: 50px; 
            color: black;
            animation: fadeIn 2s ease-in-out;
            font-family: 'Times New Roman', serif;
        }

        h1 {
            color: #ff69b4; 
            font-size: 3em;
            margin-bottom: 20px;
            animation: fadeIn 2s ease-in-out;
        }

        p {
            font-size: 1.5em;
            animation: fadeIn 3s ease-in-out;
        }

      
        @keyframes fadeIn {
            0% {
                opacity: 0;
            }
            100% {
                opacity: 1;
            }
        }

    
        .about-container {
            margin-top: 30px; 
            font-size: 1.2em;
            color: #555;
            text-align: center;
            padding: 20px;
            background-color: rgba(255, 255, 255, 0.8);
            border-radius: 10px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
            width: 70%;
            margin-left: auto;
            margin-right: auto;
        }

        .about-container h2 {
            color: #ec407a;
            font-size: 2em;
            margin-top: 20px;
        }

        .about-container p {
            color: #555;
            font-size: 1.2em;
            margin-top: 10px;
            line-height: 1.6;
        }

    
        .about-container img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            margin-top: 20px;
            border: 4px solid #ff69b4;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.2);
        }

      
        @media screen and (max-width: 768px) {
            .about-container {
                width: 90%;
            }
            .container {
                margin-top: 30px;
            }
        }
    </style>
</head>
<body>

   
    <div class="container">
        <h1>About Us</h1>
        <p>Welcome to Radiant You - Your destination for premium skincare and beauty products.</p>
    </div>

 
    <div class="about-container">
        <h2>Our Story</h2>
        <p>At Radiant You, we believe everyone deserves to feel confident and beautiful. Our products are carefully curated to bring out the best in your skin, making you feel radiant inside and out. We strive to provide high-quality skincare and beauty solutions for all your needs.</p>
        
        <h2>Our Mission</h2>
        <p>We aim to make beauty accessible to all, offering a wide range of products that cater to different skin types and preferences. We are committed to providing excellent customer service and ensuring that every product we offer meets the highest standards.</p>
        
        <h2>Our Team</h2>
        <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOFoUxmcA_YkOuasd5TEm_S6JlSNO_YoxjVA&s" alt="Team Image">
        <p>Our team is made up of passionate beauty experts dedicated to bringing you the best in skincare and beauty products. We work tirelessly to source products that deliver results and help you feel confident in your own skin.</p>
    </div>

</body>
</html>
