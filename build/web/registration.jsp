<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,javax.servlet.http.*,javax.servlet.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Page</title>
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
        .form-container p a {
            color: #d81b60;
            text-decoration: none;
            font-weight: bold;
        }
        .form-container p a:hover {
            text-decoration: underline;
        }
        .message {
            text-align: center;
            margin-top: 20px;
            font-size: 16px;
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
        <h2>Register</h2>
        <form method="post">
            <input type="text" name="username" placeholder="Enter Username" required>
            <input type="email" name="email" placeholder="Enter Email" required>
            <input type="password" name="password" placeholder="Enter Password" required>
            <button type="submit">Register</button>
        </form>
        <p>Already have an account? <a href="login.jsp">Login here</a></p>
    </div>

    <%
        
        String message = "";
        String messageClass = "";

       
        if (request.getMethod().equalsIgnoreCase("POST")) {
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            String jdbcURL = "jdbc:mysql://localhost:3306/sonu";
            String dbUser = "root";
            String dbPassword = "Sakshi_25!Par#12";

            try {
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

                String sql = "INSERT INTO users (username, email, password) VALUES (?, ?, ?)";
                PreparedStatement statement = connection.prepareStatement(sql);
                statement.setString(1, username);
                statement.setString(2, email);
                statement.setString(3, password);

                int rowsInserted = statement.executeUpdate();
                
                if (rowsInserted > 0) {
                    message = "Registration successful!";
                    messageClass = "success";  
                    
                    session.setAttribute("message", message);
                    session.setAttribute("messageClass", messageClass);
                    response.sendRedirect("login.jsp"); 
                } else {
                    message = "Something went wrong. Please try again!";
                    messageClass = "error"; 
                }

                statement.close();
                connection.close();
            } catch (Exception e) {
                message = "Error: " + e.getMessage();
                messageClass = "error";  
                e.printStackTrace();
            }
        }

       
        if (session.getAttribute("message") != null) {
            String sessionMessage = (String) session.getAttribute("message");
            String sessionMessageClass = (String) session.getAttribute("messageClass");
            out.println("<div class='message " + sessionMessageClass + "'>");
            out.println("<h3>" + sessionMessage + "</h3>");
            out.println("</div>");

           
            session.removeAttribute("message");
            session.removeAttribute("messageClass");
        }
    %>
</body>
</html>
