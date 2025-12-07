<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; }
        .container { width: 300px; margin: 100px auto; padding: 20px; background: #fff; border-radius: 5px; box-shadow: 0 0 10px #ccc; }
        .error { color: red; margin-bottom: 10px; }
        input[type=text], input[type=password] { width: 100%; padding: 8px; margin: 5px 0 15px 0; border: 1px solid #ccc; border-radius: 3px; }
        input[type=submit] { width: 100%; padding: 10px; background: #28a745; border: none; color: white; border-radius: 3px; cursor: pointer; }
        input[type=submit]:hover { background: #218838; }
    </style>
</head>
<body>
<div class="container">
    <h2>Login</h2>

    <!-- Display error message -->
    <%
        String error = request.getParameter("error");
        if (error != null) {
    %>
        <div class="error"><%= error %></div>
    <%
        }
    %>

    <form action="login" method="post">
        <label>Username:</label>
        <input type="text" name="username" required>

        <label>Password:</label>
        <input type="password" name="password" required>

        <input type="submit" value="Login">
    </form>

    <p>Don't have an account? <a href="register.jsp">Register here</a></p>
</div>
</body>
</html>
