<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Confirmation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 50%;
            margin: 100px auto;
            background-color: #fff;
            padding: 40px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 0 15px #ccc;
        }
        h1 {
            color: #28a745;
        }
        a {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: #007bff;
            font-weight: bold;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Thank You!</h1>
    <p>Your order has been placed successfully.</p>
    <%
        String orderId = request.getParameter("orderId");
        if(orderId != null) {
    %>
    <p>Order ID: <strong><%= orderId %></strong></p>
    <% } %>
    <a href="MenuServlet">Back to Menu</a>
</div>
</body>
</html>
