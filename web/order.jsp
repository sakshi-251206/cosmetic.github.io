<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Beauty Products</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.all-free-download.com/images/graphiclarge/abstract_light_pink_background_310518.jpg');
            background-color: #f4f4f4;
            margin: 20px;
            padding: 20px;
        }

        form {
            max-width: 500px;
            margin: auto;
            padding: 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
        }

        input, select, button {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            background-color: #ff6699;
            color: white;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background-color: #ff3366;
        }

        .success-message {
            text-align: center;
            background-color: #ffccdd;
            color: #d63384;
            font-size: 18px;
            font-weight: bold;
            padding: 15px;
            margin: 20px auto;
            border-radius: 8px;
            max-width: 500px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>
<body>

<h1 style="text-align: center;">Order Beauty Products</h1>

<%
boolean orderSuccess = false;

if (request.getMethod().equalsIgnoreCase("POST")) {
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String product = request.getParameter("product");
    int quantity = Integer.parseInt(request.getParameter("quantity"));

    try {
       
        Class.forName("com.mysql.cj.jdbc.Driver");

     
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/sonu", "root", "Sakshi_25!Par#12");

      
        String query = "INSERT INTO product_orders (name, email, phone, product, quantity) VALUES (?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, phone);
        ps.setString(4, product);
        ps.setInt(5, quantity);

        int rows = ps.executeUpdate();

        if (rows > 0) {
            orderSuccess = true; 
        }

        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    if (orderSuccess) {
%>
    <div class="success-message">
         Order Successfully Placed!   
        <br>Thank you for your order.
    </div>
    <script>
      
        setTimeout(function() {
            window.location.href = "payment.jsp";
        }, 3000);
    </script>
<%
    }
}
%>

<form action="order.jsp" method="post">
    <label for="name">Full Name:</label>
    <input type="text" id="name" name="name" required>

    <label for="email">Email:</label>
    <input type="email" id="email" name="email" required>

    <label for="phone">Phone Number:</label>
    <input type="tel" id="phone" name="phone" required>

    <label for="product">Select Product:</label>
    <select id="product" name="product" required>
        <option value="">Select a Product</option>
        <option value="Lipstick">Lipstick</option>
        <option value="Foundation">Foundation</option>
        <option value="Eyeliner">Eyeliner</option>
             <option value="Blush">Blush</option>
                  <option value="Lip Gloss">Lip Gloss</option>
                       <option value="Studio Fix Foundation">Studio Fix Foundation</option>
                            <option value="Compact Powder">Compact Powder</option>
                                 <option value="Organic Skincare">Organic Skincare</option>   
                                 <option value="Organic Face Serum">Organic Face Serum</option>
                                      <option value="Organic Hand Cream">Organic Hand Cream</option>
                                      <option value="Organic Body Butter">Organic Body Butter</option>
                                      <option value="other">Other</option>
                                 
        
    </select>

    <label for="quantity">Quantity:</label>
    <input type="number" id="quantity" name="quantity" min="1" required>

    <button type="submit">Place Order</button>
</form>

</body>
</html>
