<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*, java.util.List, java.util.ArrayList" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Reviews - Beauty Product Management System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
             background-image: url('https://images.all-free-download.com/images/graphiclarge/abstract_light_pink_background_310518.jpg');
            background-color: #f0f0f0;
            margin: 0;
            padding: 0;
            height: 100vh;
        }
        .container {
            text-align: center;
            margin-top: 50px;
            color: black;
        }
        h1 {
            color: #ff69b4;
            font-size: 3em;
            margin-bottom: 20px;
        }
        .form-container {
            width: 50%;
            margin: 0 auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
        .form-container input,
        .form-container textarea,
        .form-container select {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            font-size: 1.1em;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .form-container button {
            background-color: #ec407a;
            color: white;
            padding: 12px 25px;
            font-size: 1.2em;
            border-radius: 5px;
            cursor: pointer;
        }
        .form-container button:hover {
            background-color: #d81b60;
        }
        .review-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 30px;
            padding: 20px;
        }
        .review-item {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.1);
            width: 300px;
            text-align: center;
            padding: 15px;
        }
        .review-item h2 {
            font-size: 1.6em;
            color: #ec407a;
            margin-top: 0;
        }
        .review-item p {
            color: #555;
            font-size: 1.1em;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

<% 
    
    String dbURL = "jdbc:mysql://localhost:3306/sonu";
    String dbUser = "root";
    String dbPassword = "Sakshi_25!Par#12"; 

   
    String name = request.getParameter("name");
    String review = request.getParameter("review");
    String rating = request.getParameter("rating");

    if (name != null && review != null && rating != null && !name.isEmpty() && !review.isEmpty() && !rating.isEmpty()) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

            
            String query = "INSERT INTO customer_reviewss (name, review, rating) VALUES (?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, name);
            ps.setString(2, review);
            ps.setInt(3, Integer.parseInt(rating)); 
            ps.executeUpdate();

            ps.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

  
    List<String[]> reviews = new ArrayList<>();
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

        String fetchQuery = "SELECT * FROM customer_reviewss ORDER BY submitted_at DESC";
        PreparedStatement ps = conn.prepareStatement(fetchQuery);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            String reviewName = rs.getString("name");
            String reviewText = rs.getString("review");
            String reviewRating = rs.getString("rating");
            reviews.add(new String[] { reviewName, reviewText, reviewRating });
        }

        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<div class="container">
    <h1>Customer Reviews</h1>
    <p>Share your thoughts on our beauty products!</p>
</div>

<div class="form-container">
    <form method="post">
        <label for="name">Your Name:</label>
        <input type="text" id="name" name="name" required>

        <label for="review">Your Review:</label>
        <textarea id="review" name="review" rows="4" required></textarea>

        <label for="rating">Rating (1 to 5):</label>
        <select id="rating" name="rating" required>
            <option value="">Select Rating</option>
            <option value="1">1</option>
            <option value="2">2</option>
            <option value="3">3</option>
            <option value="4">4</option>
            <option value="5">5</option>
        </select>

        <button type="submit">Submit Review</button>
    </form>
</div>

<div class="review-container">
    <% for (String[] reviewData : reviews) { %>
        <div class="review-item">
            <h2><%= reviewData[0] %></h2>
            <p>"<%= reviewData[1] %>"</p>
            <p><strong>Rating: <%= reviewData[2] %>/5</strong></p>
        </div>
    <% } %>
</div>

</body>
</html>
