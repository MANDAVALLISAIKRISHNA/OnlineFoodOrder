<%@ page import="java.util.List" %>
<%@ page import="com.project.model.CartItem" %>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f1f1f1;
            margin: 0; padding: 0;
        }
        .container {
            width: 50%;
            margin: 50px auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px #ccc;
            text-align: center;
        }
        h1 {
            color: #007bff;
        }
        .btn {
            padding: 10px 20px;
            background-color: #28a745;
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            border: none;
            cursor: pointer;
            font-size: 1em;
        }
        .btn:hover {
            background-color: #218838;
        }
        table {
            width: 100%;
            margin-bottom: 20px;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #007bff;
            color: #fff;
        }
        .total {
            font-weight: bold;
            font-size: 1.2em;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Checkout</h1>
    <%
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        double grandTotal = 0;
        if (cart != null && !cart.isEmpty()) {
    %>
    <table>
        <tr>
            <th>Item</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Total</th>
        </tr>
        <%
            for (CartItem item : cart) {
                double total = item.getPrice() * item.getQuantity();
                grandTotal += total;
        %>
        <tr>
            <td><%= item.getItemName() %></td>
            <td>Rs.<%= item.getPrice() %></td>
            <td><%= item.getQuantity() %></td>
            <td>Rs.<%= total %></td>
        </tr>
        <% } %>
        <tr>
            <td colspan="3" class="total">Grand Total</td>
            <td class="total">Rs.<%= grandTotal %></td>
        </tr>
    </table>
    <form action="PlaceOrderServlet" method="post">
        <input type="submit" value="Place Order" class="btn">
    </form>
    <% } else { %>
        <p>Your cart is empty. <a href="MenuServlet">Go back to Menu</a></p>
    <% } %>
</div>
</body>
</html>
