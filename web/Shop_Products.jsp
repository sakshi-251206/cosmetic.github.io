<%@ page import="com.example.Product" %>
<html>
<head>
    <title>Product Page</title>
</head>
<body>
    <h2>Product Information</h2>

    <%
       
        Product product = new Product("Laptop", 1000.00);
        
     
        out.println("Product Name: " + product.getName() + "<br>");
        out.println("Product Price: $" + product.getPrice() + "<br>");
        
        
        product.display(); 
    %>
</body>
</html>
