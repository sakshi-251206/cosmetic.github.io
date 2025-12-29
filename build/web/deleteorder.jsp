<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Order</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.all-free-download.com/images/graphiclarge/abstract_light_pink_background_310518.jpg');
            background-color: #f4f4f4;
            background-position:center;
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;     
            align-items: center;  
            animation: backgroundAnimation 30s infinite linear;
        }
        .form-container {
            width: 100%;
            max-width: 500px;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;  
            justify-content: flex-start; 
            text-color: #ff66b2;
        }
        h2 {
            text-align: center;
            color: #ff66b2;
        }
        label {
            display: block;
            margin: 15px 0 5px;
        }
        input[type="text"], button {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            text-color: #ff66b2;
        }
        button {
            background-color: #ff66b2;
            color: white;
            font-size: 16px;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background-color: #ff66b2;
        }
        .message {
            text-align: center;
            margin-top: 20px;
            font-size: 16px;
            text-color: #ff66b2;
        }
        .success {
            color: pink;
        }
        .error {
            color: red;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Delete Order</h2>
        <form action="deleteorder.jsp" method="post">
            <label for="id">Enter Order ID to Delete:</label>
            <input type="text" id="id" name="id" placeholder="Order ID" required>
            <button type="submit">Delete Order</button>
        </form>
        <p>Want to go back? <a href="order.jsp">Go back</a></p>

       
        <div class="message">
            <%
                String orderId = request.getParameter("id");
                if (orderId != null && !orderId.isEmpty()) {
                    Connection connection = null;
                    PreparedStatement preparedStatement = null;

                    try {
                    
                        Class.forName("com.mysql.cj.jdbc.Driver");

                     
                        connection = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/sonu", 
                            "root",                           
                            "Sakshi_25!Par#12"                
                        );

                       
                        String sql = "DELETE FROM product_orders WHERE id = ?";
                        preparedStatement = connection.prepareStatement(sql);
                        preparedStatement.setString(1, orderId);

                        int rowsAffected = preparedStatement.executeUpdate();

                      
                        if (rowsAffected > 0) {
                            out.println("<p class='success'>Order with ID " + orderId + " has been deleted successfully.</p>");
                        } else {
                            out.println("<p class='error'>No order found with ID " + orderId + ".</p>");
                        }
                    } catch (Exception e) {
                        out.println("<p class='error'>Error: " + e.getMessage() + "</p>");
                        e.printStackTrace();
                    } finally {
                    
                        if (preparedStatement != null) try { preparedStatement.close(); } catch (SQLException ignore) {}
                        if (connection != null) try { connection.close(); } catch (SQLException ignore) {}
                    }
                }
            %>
        </div>
    </div>
</body>
</html>
