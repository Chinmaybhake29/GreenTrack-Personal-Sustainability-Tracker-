<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - GreenTrack</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f9f4;
            margin: 0;
            padding: 0;
            text-align: center;
        }

        header {
            padding: 30px 20px 10px;
        }

        h2 {
            color: #2e7d32;
            font-size: 2em;
            margin-bottom: 10px;
        }

        form {
            background: #fff;
            padding: 30px;
            margin: auto;
            width: 60%;
            max-width: 500px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 10px;
            text-align: left;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
            color: #2e7d32;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            background-color: #66bb6a;
            color: white;
            padding: 12px 20px;
            margin-top: 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            width: 100%;
        }

        input[type="submit"]:hover {
            background-color: #4caf50;
        }

        .message {
            color: red;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .login-link {
            margin-top: 20px;
            font-size: 0.95em;
        }

        footer {
            margin-top: 40px;
            padding: 20px;
            font-size: 0.9em;
            color: #888;
        }
    </style>
</head>
<body>
    <header>
        <h2>Create Account</h2>
    </header>

    <% String message = (String) request.getAttribute("message");
       if (message != null) { %>
        <div class="message"><%= message %></div>
    <% } %>

    <form action="register" method="post">
        <label for="name">Name:</label>
        <input type="text" name="name" id="name" required>

        <label for="email">Email:</label>
        <input type="email" name="email" id="email" required>

        <label for="password">Password:</label>
        <input type="password" name="password" id="password" required>

        <label for="role">Role:</label>
        <select name="role" id="role" required>
            <option value="user">User</option>
            <option value="admin">Admin</option>
        </select>

        <input type="submit" value="Register">
    </form>

    <div class="login-link">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>

    <footer>
        &copy; 2025 GreenTrack. All rights reserved.
    </footer>
</body>
</html>