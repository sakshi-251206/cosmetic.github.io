<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Product Details | NB Beauty</title>
<style>
    body { font-family: Arial; background:#f4f4f4; margin:20px;}
    .container { max-width:600px; margin:auto; padding:20px; background:white; border-radius:10px;}
    .add-btn { background:#e80071; color:#fff; padding:12px; border:none; border-radius:6px; cursor:pointer;}
    .add-btn:hover { background:#c70060; }
    .message { text-align:center; margin-top:15px; font-weight:bold; color:green; }
    .cart-icon { position:fixed; top:20px; right:20px; font-size:28px; cursor:pointer; }
</style>
</head>
<body>

<!-- CART ICON -->
<a href="cart.jsp" class="cart-icon">🛒</a>

<%
    String id = request.getParameter("id");
    Map<String, String[]> products = new HashMap<>();
    products.put("1", new String[]{"Hydrating Face Cream", "₹3285"});
    products.put("2", new String[]{"Vitamin C Serum", "₹899"});
    String[] product = (id != null) ? products.get(id) : null;

    String message = "";
    if(request.getMethod().equalsIgnoreCase("POST") && product != null){
        int userId = 1;
        String productId = request.getParameter("product_id");
        String productName = request.getParameter("product_name");
        String price = request.getParameter("price");
        int quantity = 1;

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/sonu","root","Sakshi_25!Par#12");

            String sql = "INSERT INTO cart (user_id, product_id, product_name, price, quantity) VALUES (?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1,userId);
            ps.setString(2, productId);
            ps.setString(3, productName);
            ps.setString(4, price);
            ps.setInt(5, quantity);

            int rows = ps.executeUpdate();
            if(rows>0) message="✅ Product added to your bag!";
            else message="❌ Failed to add product.";

            ps.close();
            con.close();
        }catch(Exception e){ e.printStackTrace(); message="Error: "+e.getMessage();}
    }
%>

<div class="container">
<% if(product!=null){ %>
    <h2><%= product[0] %></h2>
    <p>Price: <%= product[1] %></p>

    <!-- Add to Bag Button -->
    <form method="post">
        <input type="hidden" name="product_id" value="<%= id %>">
        <input type="hidden" name="product_name" value="<%= product[0] %>">
        <input type="hidden" name="price" value="<%= product[1] %>">
        <button type="submit" class="add-btn">Add to Bag</button>
    </form>

    <div class="message"><%= message %></div>
<% } else { %>
    <h3>Product not found</h3>
<% } %>
</div>

</body>
</html>
