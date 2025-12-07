<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; }
        .container { width: 300px; margin: 100px auto; padding: 20px; background: #fff; border-radius: 5px; box-shadow: 0 0 10px #ccc; }
        .error { color: red; margin-bottom: 10px; }
        input[type=text], input[type=password], input[type=email] { width: 100%; padding: 8px; margin: 5px 0 15px 0; border: 1px solid #ccc; border-radius: 3px; }
        input[type=submit] { width: 100%; padding: 10px; background: #007bff; border: none; color: white; border-radius: 3px; cursor: pointer; }
        input[type=submit]:hover { background: #0056b3; }
    </style>
</head>
<body>
<div class="container">
    <h2>Register</h2>

    <!-- Display error message -->
    <%
        String error = request.getParameter("error");
        if (error != null) {
    %>
        <div class="error"><%= error %></div>
    <%
        }
    %>

    <form action="register" method="post">
        <label>Username:<span style="color:red">*</span></label>
        <input type="text" name="username" required>

        <label>Password:<span style="color:red">*</span></label>
        <input type="password" name="password" required>

        <label>Email:</label>
        <input type="email" name="email" placeholder="Enter your email (optional)">

        <input type="submit" value="Register">
    </form>

    <p>Already have an account? <a href="login.jsp">Login here</a></p>
</div>
</body>
</html>
