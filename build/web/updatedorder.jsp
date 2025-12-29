<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Order Information</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            animation: backgroundAnimation 30s infinite linear;
        }
        .form-container {
            width: 300px;
            padding: 20px;
            border: 1px solid #f8bbd0;
            border-radius: 5px;
            background-color: #ffffff;
            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .form-container h2 {
            text-align: center;
            color: #ec407a;
        }
        .form-container input, .form-container select {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            box-sizing: border-box;
            border: 1px solid #f8bbd0;
            border-radius: 5px;
        }
        .form-container button {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            background-color: #ec407a;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .form-container button:hover {
            background-color: #d81b60;
        }
        .form-container p {
            text-align: center;
            margin-top: 15px;
            color: #ec407a;
            font-size: 14px;
        }
        .message {
            text-align: center;
            margin-top: 20px;
            font-size: 16px;
        }
        .success {
            color: #f8bbd0;
        }
        .error {
            color: red;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Update Order Information</h2>
        <form method="post">
            
           
            <input type="text" name="id" placeholder="Enter Order ID" required>
            
            <%
                String orderId = request.getParameter("id");
                String existingProduct = "";
                String existingQuantity = "";

                if (orderId != null && !orderId.isEmpty()) {
                    String jdbcURL = "jdbc:mysql://localhost:3306/sonu";
                    String dbUser = "root";
                    String dbPassword = "Sakshi_25!Par#12";

                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

                      
                        String sql = "SELECT product, quantity FROM product_orders WHERE id = ?";
                        PreparedStatement statement = connection.prepareStatement(sql);
                        statement.setInt(1, Integer.parseInt(orderId));  

                        ResultSet resultSet = statement.executeQuery();
                        if (resultSet.next()) {
                            existingProduct = resultSet.getString("product");
                            existingQuantity = resultSet.getString("quantity");
                        } else {
                            out.println("<h3 style='color: red; text-align: center;'>No order found with ID " + orderId + "</h3>");
                        }

                        resultSet.close();
                        statement.close();
                        connection.close();
                    } catch (Exception e) {
                        out.println("<h3 style='color: red; text-align: center;'>Error: " + e.getMessage() + "</h3>");
                        e.printStackTrace();
                    }
                }
            %>

           
            <select name="product" required>
                <option value="">Select New Product</option>
                <option value="Lipstick" <%= existingProduct.equals("Lipstick") ? "selected" : "" %>>Lipstick</option>
                <option value="Foundation" <%= existingProduct.equals("Foundation") ? "selected" : "" %>>Foundation</option>
                <option value="Eyeliner" <%= existingProduct.equals("Eyeliner") ? "selected" : "" %>>Eyeliner</option>
                <option value="Studio Fix Foundation" <%= existingProduct.equals("Studio Fix Foundation") ? "selected" : "" %>>Studio Fix Foundation</option>
                <option value="Organic" <%= existingProduct.equals("Organic") ? "selected" : "" %>>Organic</option>
                <option value="Organic Face Scrum" <%= existingProduct.equals("Organic Face Scrum") ? "selected" : "" %>>Organic Face Scrum</option>
                <option value="Organic Hand Scrum" <%= existingProduct.equals("Organic Hand Scrum") ? "selected" : "" %>>Organic Hand Scrum</option>
                <option value="Organic Body Butter" <%= existingProduct.equals("Organic Body Butter") ? "selected" : "" %>>Organic Body Butter</option>
            </select>

          
            <select name="quantity" required>
                <option value="">Select New Quantity</option>
                <option value="1" <%= existingQuantity.equals("1") ? "selected" : "" %>>1</option>
                <option value="2" <%= existingQuantity.equals("2") ? "selected" : "" %>>2</option>
                <option value="3" <%= existingQuantity.equals("3") ? "selected" : "" %>>3</option>
                <option value="4" <%= existingQuantity.equals("4") ? "selected" : "" %>>4</option>
                <option value="5" <%= existingQuantity.equals("5") ? "selected" : "" %>>5</option>
                <option value="6" <%= existingQuantity.equals("6") ? "selected" : "" %>>6</option>
                <option value="7" <%= existingQuantity.equals("7") ? "selected" : "" %>>7</option>
                <option value="8" <%= existingQuantity.equals("8") ? "selected" : "" %>>8</option>
                <option value="9" <%= existingQuantity.equals("9") ? "selected" : "" %>>9</option>
                <option value="10" <%= existingQuantity.equals("10") ? "selected" : "" %>>10</option>
            </select>

            <button type="submit">Update Order</button>
        </form>
        <p>Want to go back? <a href="order.jsp">Go back</a></p>

        <%
            if (request.getMethod().equalsIgnoreCase("POST")) {
                String product = request.getParameter("product");
                String quantity = request.getParameter("quantity");

                String jdbcURL = "jdbc:mysql://localhost:3306/sonu";
                String dbUser = "root";
                String dbPassword = "Sakshi_25!Par#12";

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

                   
                    String sql = "UPDATE product_orders SET product = ?, quantity = ? WHERE id = ?";
                    PreparedStatement statement = connection.prepareStatement(sql);
                    statement.setString(1, product);
                    statement.setInt(2, Integer.parseInt(quantity));
                    statement.setInt(3, Integer.parseInt(orderId));  

                    int rowsUpdated = statement.executeUpdate();

                   
                    String messageClass = rowsUpdated > 0 ? "success" : "error";
                    String messageText = rowsUpdated > 0 ? "Order updated successfully!" : "No order found with ID " + orderId;

                    out.println("<div class='message " + messageClass + "'>");
                    out.println("<h3>" + messageText + "</h3>");
                    out.println("</div>");

                    statement.close();
                    connection.close();
                } catch (Exception e) {
                    out.println("<div class='message error'>");
                    out.println("<h3>Error: " + e.getMessage() + "</h3>");
                    out.println("</div>");
                    e.printStackTrace();
                }
            }
        %>
    </div>
</body>
</html>
