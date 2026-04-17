<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Pub Management</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css">

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            height: 100vh;
            background: linear-gradient(135deg, #0f172a, #1e293b);
            display: flex;
            justify-content: center;
            align-items: center;
            color: #e2e8f0;
        }

        .container {
            width: 100%;
            max-width: 450px;
            background: rgba(30, 41, 59, 0.85);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }

        h1 {
            text-align: center;
            margin-bottom: 20px;
        }

        .form label {
            display: block;
            margin-top: 10px;
            margin-bottom: 5px;
            font-size: 14px;
            color: #94a3b8;
        }

        .form input {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: none;
            outline: none;
            background: #1e293b;
            color: white;
        }

        .form input:focus {
            border: 1px solid #3b82f6;
        }

        button {
            width: 100%;
            margin-top: 15px;
            padding: 10px;
            border-radius: 8px;
            border: none;
            background: #10b981;
            color: white;
            font-weight: bold;
            cursor: pointer;
        }

        .error {
            background: #7f1d1d;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 10px;
            color: #fecaca;
        }

        .message {
            background: #064e3b;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 10px;
            color: #6ee7b7;
        }

        .bottom-text {
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
            color: #94a3b8;
        }

        a {
            color: #60a5fa;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>🍻 Create Account</h1>

    <% if (request.getAttribute("error") != null) { %>
        <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>

    <% if (request.getAttribute("message") != null) { %>
        <div class="message"><%= request.getAttribute("message") %></div>
    <% } %>

    <form action="${pageContext.request.contextPath}/register" method="post" class="form">

        <label for="name">Full Name</label>
        <input type="text" id="name" name="name" value="${param.name}" required>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" value="${param.email}" required>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" required>

        <label for="confirmPassword">Confirm Password</label>
        <input type="password" id="confirmPassword" name="confirmPassword" required>

        <button type="submit">Register</button>

    </form>

    <p class="bottom-text">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login">Login</a>
    </p>

</div>

</body>
</html>