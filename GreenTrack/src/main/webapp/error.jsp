<%@ page language="java" contentType="text/html; charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error - GreenTrack</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body { font-family: Arial, sans-serif; text-align: center; margin-top: 100px; }
        .error-box {
            background: #ffe5e5;
            color: #d8000c;
            padding: 20px;
            border-radius: 10px;
            display: inline-block;
            box-shadow: 0 4px 6px rgba(0,0,0,0.2);
        }
        a { text-decoration: none; color: #0066cc; }
    </style>
</head>
<body>
    <div class="error-box">
        <h2>⚠️ Oops! Something went wrong.</h2>
        <p><b>Error:</b> <%= exception != null ? exception.getMessage() : "Unknown error" %></p>
        <p><a href="index.html">Go back to Home</a></p>
    </div>
</body>
</html>
