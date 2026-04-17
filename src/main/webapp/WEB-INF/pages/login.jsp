<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/login.css">

    <meta name="viewport" content="width=device-width, initial-scale=1">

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
            max-width: 420px;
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

        .form div {
            margin-bottom: 15px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-size: 14px;
            color: #94a3b8;
        }

        input {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: none;
            outline: none;
            background: #1e293b;
            color: white;
        }

        input:focus {
            border: 1px solid #3b82f6;
        }

        .btn-primary {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: none;
            background: #3b82f6;
            color: white;
            cursor: pointer;
            font-weight: bold;
        }

        .btn-secondary {
            color: #60a5fa;
            text-decoration: none;
        }

        .form-actions {
            margin-top: 15px;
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

        a {
            color: #60a5fa;
        }

        .bottom-text {
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
            color: #94a3b8;
        }
    </style>

</head>

<body>

<div class="container">
    <h1>🍺 Welcome Back</h1>

    <% if (request.getAttribute("error") != null) { %>
        <div class="error"><%= request.getAttribute("error") %></div>
    <% } else if (request.getAttribute("message") != null) { %>
        <div class="message"><%= request.getAttribute("message") %></div>
    <% } %>

    <% if (session.getAttribute("successMessage") != null) { %>
        <div class="message"><%= session.getAttribute("successMessage") %></div>
        <% session.removeAttribute("successMessage"); %>
    <% } %>

    <form class="form" action="${pageContext.request.contextPath}/login" method="post">

        <div>
            <label for="email">Email Address</label>
            <input id="email" name="email" type="email" placeholder="you@example.com" required>
        </div>

        <div>
            <label for="password">Password</label>
            <input id="password" name="password" type="password" placeholder="••••••••">
        </div>

        <div style="display:flex; justify-content:space-between; align-items:center;">
            <label style="font-weight:400; font-size:0.9rem;">
                <input type="checkbox" name="remember"> Remember me
            </label>
            <a href="${pageContext.request.contextPath}/forgot-password" class="btn-secondary">Forgot?</a>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn-primary">Sign in</button>
        </div>

    </form>

    <p class="bottom-text">
        Don’t have an account?
        <a href="${pageContext.request.contextPath}/register">Register</a>
    </p>
</div>

</body>
</html>