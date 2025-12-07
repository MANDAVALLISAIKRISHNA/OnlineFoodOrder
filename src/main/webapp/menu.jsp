<%@ page import="java.util.List" %>
<%@ page import="com.project.model.MenuItem" %>
<!DOCTYPE html>
<html>
<head>
    <title>Delicious Bites</title>
    <style>
        body {
            font-family: sans-serif;
            background-color: #fff5e6;
            margin: 0;
            padding: 0;
        }

        h1, h2 {
            text-align: center;
            color: #e74c3c;
        }

        .search-sort-container {
            display: flex;
            justify-content: center;
            margin: 20px 0;
            gap: 10px;
        }

        input[type="text"], select {
            padding: 10px;
            border-radius: 20px;
            border: 1px solid #ccc;
            outline: none;
            font-size: 14px;
        }

        input[type="text"]::placeholder {
            color: #aaa;
        }

        input[type="submit"] {
            padding: 10px 20px;
            background-color: #e67e22;
            color: white;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            font-size: 14px;
            transition: 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #d35400;
        }

        .menu-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            padding: 20px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .menu-card {
            background-color: #fff;
            border-radius: 15px;
            padding: 15px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 12px rgba(0,0,0,0.2);
        }

        .menu-card h3 {
            margin: 0 0 10px 0;
            color: #e74c3c;
        }

        .price-tag {
            display: inline-block;
            background-color: #e67e22;
            color: white;
            padding: 5px 10px;
            border-radius: 15px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .add-cart-btn {
            padding: 8px 15px;
            background-color: #e67e22;
            color: white;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            transition: 0.3s;
            width: 100%;
            font-size: 14px;
        }

        .add-cart-btn:hover {
            background-color: #d35400;
        }

        form {
            margin: 0;
        }
    </style>
</head>
<body>

<h1>Explore Our Delicious Menu</h1>
<h2>Available Dishes</h2>

<!-- Search and Sort Form -->
<div class="search-sort-container">
    <form method="get" action="MenuServlet" style="display:flex; gap:10px;">
        <input type="text" name="search" placeholder="Search items..." 
               value="<%= request.getAttribute("search") != null ? request.getAttribute("search") : "" %>">
        <select name="sort">
            <option value="">Sort by Price</option>
            <option value="asc" <%= "asc".equals(request.getAttribute("sort")) ? "selected" : "" %>>Low to High</option>
            <option value="desc" <%= "desc".equals(request.getAttribute("sort")) ? "selected" : "" %>>High to Low</option>
        </select>
        <input type="submit" value="Apply">
    </form>
</div>

<!-- Menu Items -->
<div class="menu-container">
    <%
        List<MenuItem> menuList = (List<MenuItem>) request.getAttribute("menuList");
        if (menuList != null && !menuList.isEmpty()) {
            for (MenuItem item : menuList) {
    %>
    <div class="menu-card">
        <h3><%= item.getItemName() %></h3>
        <div class="price-tag">Rs.<%= item.getPrice() %></div>
        <form action="AddToCartServlet" method="post">
            <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
            <input type="hidden" name="itemName" value="<%= item.getItemName() %>">
            <input type="hidden" name="price" value="<%= item.getPrice() %>">
            <button type="submit" class="add-cart-btn">Add to Cart</button>
        </form>
    </div>
    <%      }
        } else { %>
    <div style="grid-column: 1/-1; text-align:center; color:#888;">No items found.</div>
    <% } %>
</div>

</body>
</html>
