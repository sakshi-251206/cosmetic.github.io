<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete User</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #fce4ec;
        }
        .form-container {
            width: 300px;
            margin: 0 auto;
            padding: 20px;
            border: 1px solid #f8bbd0;
            border-radius: 5px;
            background-color: #ffffff;
            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
        }
        .form-container h2 {
            text-align: center;
            color: #ec407a;
        }
        .form-container input {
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
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Delete User</h2>
        <form method="post">
            <input type="text" name="id" placeholder="Enter User ID to delete" required>
            <button type="submit">Delete</button>
        </form>
        <p>Want to login? <a href="login.jsp">Login here</a></p>
    </div>

    <%
        if (request.getMethod().equalsIgnoreCase("POST")) {
            String userId = request.getParameter("id");

            String jdbcURL = "jdbc:mysql://localhost:3306/sonu";
            String dbUser = "root";
            String dbPassword = "Sakshi_25!Par#12";

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

             
                String sql = "DELETE FROM users WHERE id = ?";
                PreparedStatement statement = connection.prepareStatement(sql);
                statement.setInt(1, Integer.parseInt(userId));  

                int rowsDeleted = statement.executeUpdate();

                if (rowsDeleted > 0) {
                    out.println("<h3 style='color: green; text-align: center;'>User deleted successfully!</h3>");
                } else {
                    out.println("<h3 style='color: red; text-align: center;'>No user found with ID " + userId + "</h3>");
                }

                statement.close();
                connection.close();
            } catch (Exception e) {
                out.println("<h3 style='color: red; text-align: center;'>Error: " + e.getMessage() + "</h3>");
                e.printStackTrace();
            }
        }
    %>
</body>
</html>
