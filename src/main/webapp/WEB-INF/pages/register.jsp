<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Register | Pub Management System</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #0f172a, #1e293b, #334155);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #0f172a;
        }

        .auth-card {
            width: 440px;
            background: #ffffff;
            padding: 40px;
            border-radius: 24px;
            box-shadow: 0 25px 70px rgba(0,0,0,0.35);
        }

        .logo {
            text-align: center;
            margin-bottom: 25px;
        }

        .logo h1 {
            margin: 0;
            font-size: 30px;
            color: #0f172a;
        }

        .logo p {
            margin-top: 8px;
            color: #64748b;
        }

        h2 {
            text-align: center;
            margin-bottom: 28px;
            color: #1e293b;
        }

        label {
            display: block;
            margin-bottom: 7px;
            font-weight: 700;
            color: #334155;
        }

        input {
            width: 100%;
            padding: 14px;
            margin-bottom: 18px;
            border: 1px solid #cbd5e1;
            border-radius: 14px;
            font-size: 15px;
            background: #f8fafc;
        }

        input:focus {
            outline: none;
            border-color: #2563eb;
            background: #ffffff;
            box-shadow: 0 0 0 4px rgba(37,99,235,0.15);
        }

        .btn {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 999px;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 12px 25px rgba(37,99,235,0.35);
        }

        .btn:hover {
            background: linear-gradient(135deg, #1d4ed8, #1e40af);
        }

        .bottom-text {
            text-align: center;
            margin-top: 24px;
            color: #64748b;
        }

        .bottom-text a {
            color: #2563eb;
            font-weight: 700;
            text-decoration: none;
        }

        .error {
            background: #fee2e2;
            color: #b91c1c;
            padding: 12px;
            border-radius: 12px;
            text-align: center;
            font-weight: 700;
            margin-bottom: 18px;
        }
    </style>
</head>
<body>

<div class="auth-card">
    <div class="logo">
        <h1>Pub Management</h1>
        <p>Create your employee account</p>
    </div>

    <h2>Register</h2>

    <% if (error != null) { %>
        <div class="error"><%= error %></div>
    <% } %>

    <form action="<%=request.getContextPath()%>/register" method="post">
        <label>Name</label>
        <input type="text" name="name" placeholder="Enter your full name" required>

        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>

        <label>Password</label>
        <input type="password" name="password" placeholder="Create password" required>

        <button type="submit" class="btn">Create Account</button>
    </form>

    <div class="bottom-text">
        Already have an account?
        <a href="<%=request.getContextPath()%>/login">Login here</a>
    </div>
</div>

</body>
</html>