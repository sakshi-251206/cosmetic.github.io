<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payment Page</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.all-free-download.com/images/graphiclarge/abstract_light_pink_background_310518.jpg');
            margin: 20px;
            padding: 20px;
            background-color: #f4f4f4;
        }
        form {
            max-width: 400px;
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
            background-color: #ff69b4; 
            color: white;
            font-weight: bold;
            cursor: pointer;
        }
        button:hover {
            background-color: #ff1493; 
        }
    </style>
    <script>
       
        function toggleFields() {
            const paymentMode = document.getElementById("payment_mode").value;
            const cardFields = document.getElementById("card-fields");
            const cashHolderField = document.getElementById("cash-holder-field");

            if (paymentMode === "Card") {
                cardFields.style.display = "block";
                cashHolderField.style.display = "none";
            } else if (paymentMode === "Cash on Delivery") {
                cardFields.style.display = "none";
                cashHolderField.style.display = "block";
            } else {
                cardFields.style.display = "none";
                cashHolderField.style.display = "none";
            }
        }
    </script>
</head>
<body>

   <h1 style="text-align: center;">Payment Details</h1>

<%
    String message = "";  
    if (request.getMethod().equalsIgnoreCase("POST")) {
      
        String cardNumber = request.getParameter("card_number");
        String expiryDate = request.getParameter("expiry_date");
        String cvv = request.getParameter("cvv");
        String billingAddress = request.getParameter("billing_address");
        String paymentMode = request.getParameter("payment_mode");
        String cashHolderName = request.getParameter("cash_holder_name");

        try {
           
            Class.forName("com.mysql.cj.jdbc.Driver");

         
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/sonu", "root", "Sakshi_25!Par#12");

          
            String query = "INSERT INTO payment_details (card_number, expiry_date, cvv, billing_address, payment_mode, cash_holder_name) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);

         
            ps.setString(1, cardNumber != null && !cardNumber.isEmpty() ? cardNumber : "N/A");
            ps.setString(2, expiryDate != null && !expiryDate.isEmpty() ? expiryDate : "N/A");
            ps.setString(3, cvv != null && !cvv.isEmpty() ? cvv : "N/A");
            ps.setString(4, billingAddress);
            ps.setString(5, paymentMode);
            ps.setString(6, cashHolderName != null && !cashHolderName.isEmpty() ? cashHolderName : "N/A");

          
            int rows = ps.executeUpdate();

           
            if (rows > 0) {
               message = "<h3 style='text-align:center;'>Payment successful! Your details have been recorded.</h3>";

            } else {
                message = "<h3>Failed to process payment. Please try again.</h3>";
            }

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            message = "<h3>Error: " + e.getMessage() + "</h3>";
        }
    }
%>


<form action="payment.jsp" method="post">
    <label for="payment_mode">Payment Mode:</label>
    <select id="payment_mode" name="payment_mode" onchange="toggleFields()" required>
        <option value="">Select Payment Mode</option>
        <option value="Card">Card</option>
        <option value="UPI">UPI</option>
        <option value="Cash on Delivery">Cash on Delivery</option>
    </select>

    <!-- Card Fields -->
    <div id="card-fields" style="display: none;">
        <label for="card_number">Card Number:</label>
        <input type="text" id="card_number" name="card_number" maxlength="16">

        <label for="expiry_date">Expiry Date:</label>
        <input type="month" id="expiry_date" name="expiry_date">

        <label for="cvv">CVV:</label>
        <input type="text" id="cvv" name="cvv" maxlength="3">
    </div>

   
    <div id="cash-holder-field" style="display: none;">
        <label for="cash_holder_name">Cash Holder Name:</label>
        <input type="text" id="cash_holder_name" name="cash_holder_name">
    </div>

    <label for="billing_address">Billing Address:</label>
    <input type="text" id="billing_address" name="billing_address" required>

    <button type="submit">Submit Payment</button>
</form>


<%= message %> 

</body>
</html>
