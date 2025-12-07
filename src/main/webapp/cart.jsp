<%@ page import="java.util.List" %>
<%@ page import="com.project.model.CartItem" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Cart</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
            margin: 0; padding: 0;
        }
        .container {
            width: 70%;
            margin: 50px auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px #ccc;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #007bff;
            color: #fff;
        }
        .btn {
            padding: 8px 15px;
            background-color: #28a745;
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            border: none;
            cursor: pointer;
        }
        .btn-danger {
            background-color: #dc3545;
        }
        .total {
            font-weight: bold;
            font-size: 1.2em;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>My Cart</h1>
    <%
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        double grandTotal = 0;
    %>
    <%
        if (cart != null && !cart.isEmpty()) {
    %>
    <form action="checkout.jsp" method="post">
        <table>
            <tr>
                <th>Item</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Total</th>
                <th>Action</th>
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
                <td>
                    <form action="RemoveFromCartServlet" method="post">
                        <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
                        <input type="submit" value="Remove" class="btn btn-danger">
                    </form>
                </td>
            </tr>
            <% } %>
            <tr>
                <td colspan="3" class="total">Grand Total</td>
                <td colspan="2" class="total">Rs.<%= grandTotal %></td>
            </tr>
        </table>
        <br>
        <a href="MenuServlet" class="btn">Continue Shopping</a>
        <input type="submit" value="Checkout" class="btn">
    </form>
    <% } else { %>
        <p>Your cart is empty. <a href="MenuServlet">Go to Menu</a></p>
    <% } %>
</div>
</body>
</html>
