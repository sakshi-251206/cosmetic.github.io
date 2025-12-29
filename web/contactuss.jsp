<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*, javax.servlet.*, javax.servlet.http.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - Beauty Product Management System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.all-free-download.com/images/graphiclarge/abstract_light_pink_background_310518.jpg');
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

        .container {
            text-align: center;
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

        
        .contact-form {
            text-align: left;
            display: inline-block;
            padding: 20px;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.1);
            width: 400px;
        }

        .contact-form input,
        .contact-form textarea {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            font-size: 1.1em;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .contact-form button {
            background-color: #ec407a;
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 1.2em;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .contact-form button:hover {
            background-color: #d81b60;
        }

      
        @keyframes fadeIn {
            0% {
                opacity: 0;
            }
            100% {
                opacity: 1;
            }
        }

     
        .success-message {
            color: green;
            font-size: 1.5em;
            margin-top: 20px;
        }
    </style>
</head>
<body>

<% 
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String message = request.getParameter("message");


    if (name != null && email != null && phone != null && address != null && message != null) {
        try {
       
            String dbURL = "jdbc:mysql://localhost:3306/sonu";
            String dbUser = "root";
            String dbPassword = "Sakshi_25!Par#12"; 

            
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

            
            String query = "INSERT INTO contact_messages (name, email, phone, address, message) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(query);

            
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, address);
            ps.setString(5, message);

            
            ps.executeUpdate();

            ps.close();
            conn.close();

          
            session.setAttribute("successMessage", "Your message has been sent successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>

  
    <div class="container">
        <h1>Contact Us</h1>
        <p>We would love to hear from you! Please fill out the form below and we'll get back to you as soon as possible.</p>
    </div>

  
    <div class="container">
        <%
            String successMessage = (String) session.getAttribute("successMessage");
            if (successMessage != null) {
        %>
            <div class="success-message"><%= successMessage %></div>
        <%
                session.removeAttribute("successMessage"); 
            }
        %>
    </div>

   
    <div class="container">
        <div class="contact-form">
            <form method="post">
                <label for="name">Your Name:</label>
                <input type="text" id="name" name="name" required>

                <label for="email">Your Email:</label>
                <input type="email" id="email" name="email" required>

                <label for="phone">Your Phone Number:</label>
                <input type="tel" id="phone" name="phone" required>

                <label for="address">Your Address:</label>
                <textarea id="address" name="address" rows="3" required></textarea>

                <label for="message">Your Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>

                <button type="submit">Send Message</button>
            </form>
        </div>
    </div>

</body>
</html>
