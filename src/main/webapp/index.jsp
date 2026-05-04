<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>PubMS | Home</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f4f7fb;
            color: #0f172a;
        }

        .navbar {
            height: 80px;
            padding: 0 60px;
            background: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 8px 25px rgba(15,23,42,0.08);
        }

        .logo {
            font-size: 28px;
            font-weight: 900;
            color: #2563eb;
        }

        .nav a {
            text-decoration: none;
            padding: 12px 26px;
            border-radius: 999px;
            font-weight: 700;
            margin-left: 12px;
        }

        .signin {
            border: 2px solid #2563eb;
            color: #2563eb;
        }

        .register {
            background: linear-gradient(135deg, #2563eb, #7c3aed);
            color: white;
        }

        .hero {
            width: 90%;
            margin: 55px auto;
            padding: 90px 40px;
            border-radius: 35px;
            text-align: center;
            color: white;
            background: linear-gradient(135deg, #2563eb, #06b6d4, #14b8a6);
            box-shadow: 0 30px 80px rgba(37,99,235,0.3);
        }

        .hero h1 {
            font-size: 58px;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 22px;
            margin-bottom: 35px;
        }

        .hero a {
            text-decoration: none;
            padding: 15px 34px;
            border-radius: 999px;
            font-weight: 800;
            margin: 8px;
            display: inline-block;
        }

        .primary {
            background: white;
            color: #2563eb;
        }

        .secondary {
            border: 2px solid white;
            color: white;
        }

        .features {
            width: 90%;
            margin: 60px auto;
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
        }

        .card {
            background: white;
            padding: 40px;
            border-radius: 28px;
            text-align: center;
            box-shadow: 0 20px 50px rgba(15,23,42,0.1);
        }

        .card .icon {
            font-size: 42px;
            margin-bottom: 18px;
        }

        .card h3 {
            color: #2563eb;
            font-size: 24px;
            margin-bottom: 14px;
        }

        .card p {
            color: #475569;
            line-height: 1.6;
        }

        footer {
            text-align: center;
            padding: 30px;
            color: #64748b;
        }
    </style>
</head>
<body>

<div class="navbar">
    <div class="logo">🍺 PubMS</div>

    <div class="nav">
        <a class="signin" href="<%=request.getContextPath()%>/login">Sign In</a>
        <a class="register" href="<%=request.getContextPath()%>/register">Register</a>
    </div>
</div>

<section class="hero">
    <h1>Pub Management System</h1>
    <p>Manage drinks, stock, and employees through a secure role-based platform.</p>

    <a class="primary" href="<%=request.getContextPath()%>/login">Get Started</a>
    <a class="secondary" href="<%=request.getContextPath()%>/register">Create Account</a>
</section>

<section class="features">
    <div class="card">
        <div class="icon">🍹</div>
        <h3>Drink Management</h3>
        <p>Admins can add, edit, delete, and monitor drink inventory.</p>
    </div>

    <div class="card">
        <div class="icon">📦</div>
        <h3>Stock Control</h3>
        <p>Employees can search drinks and update stock quickly.</p>
    </div>

    <div class="card">
        <div class="icon">👥</div>
        <h3>Employee Access</h3>
        <p>Admins can manage employee accounts with role-based access.</p>
    </div>
</section>

<footer>
    © 2026 Pub Management System
</footer>

</body>
</html>