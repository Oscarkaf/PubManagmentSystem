<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Pub Management System</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/login.css">

<style>

body{
    margin:0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(120deg,#f6f9ff,#eef2ff);
}

/* NAVBAR */
.navbar{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:20px 40px;
    background:white;
    box-shadow:0 4px 20px rgba(0,0,0,0.05);
}

.logo{
    font-size:1.4rem;
    font-weight:600;
    color:#667eea;
}

.nav-buttons a{
    margin-left:15px;
    text-decoration:none;
    padding:10px 22px;
    border-radius:25px;
    font-size:0.9rem;
    transition:.3s;
}

.nav-login{
    border:2px solid #667eea;
    color:#667eea;
}

.nav-login:hover{
    background:#667eea;
    color:white;
}

.nav-register{
    background:linear-gradient(135deg,#667eea,#764ba2);
    color:white;
}

.nav-register:hover{
    transform:translateY(-2px);
}

/* CONTAINER */
.container{
    max-width:1300px;
    margin:auto;
    padding:40px 30px;
}

/* HERO */
.hero{
    text-align:center;
    padding:80px 20px;
    border-radius:20px;
    background: linear-gradient(135deg,#4facfe,#00f2fe);
    color:white;
    box-shadow:0 20px 40px rgba(0,0,0,0.15);
    margin-bottom:60px;
}

.hero h1{
    font-size:3rem;
    margin-bottom:15px;
}

.hero p{
    font-size:1.2rem;
    opacity:.95;
}

/* FEATURES */
.features{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
    gap:30px;
}

.feature-card{
    background:white;
    padding:35px;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.06);
    text-align:center;
    transition:.3s;
}

.feature-card:hover{
    transform:translateY(-10px);
    box-shadow:0 20px 40px rgba(0,0,0,0.12);
}

.feature-card h3{
    color:#2c7be5;
    margin-bottom:12px;
}

.feature-card p{
    color:#555;
    line-height:1.6;
}

/* CTA BUTTONS */
.cta-buttons{
    text-align:center;
    margin-top:50px;
}

.btn-primary{
    background:linear-gradient(135deg,#667eea,#764ba2);
    color:white;
    padding:14px 36px;
    border-radius:30px;
    text-decoration:none;
    margin:10px;
    display:inline-block;
    box-shadow:0 8px 20px rgba(0,0,0,0.15);
    transition:.3s;
}

.btn-primary:hover{
    transform:translateY(-3px);
}

.btn-secondary{
    border:2px solid #667eea;
    color:#667eea;
    padding:14px 36px;
    border-radius:30px;
    text-decoration:none;
    margin:10px;
    display:inline-block;
    transition:.3s;
}

.btn-secondary:hover{
    background:#667eea;
    color:white;
}

</style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">🍺 PubMS</div>
    <div class="nav-buttons">
        <a href="${pageContext.request.contextPath}/login" class="nav-login">Sign In</a>
        <a href="${pageContext.request.contextPath}/register" class="nav-register">Register</a>
    </div>
</div>

<div class="container">

    <div class="hero">
        <h1>Welcome to Pub Management System</h1>
        <p>Manage your pub's drinks inventory, orders, and customers efficiently</p>
    </div>

    <div class="features">

        <div class="feature-card">
            <h3>🍺 Drink Management</h3>
            <p>Easily manage your drink inventory with categories, prices, and stock levels</p>
        </div>

        <div class="feature-card">
            <h3>📊 Order Processing</h3>
            <p>Process customer orders with automatic stock management and transaction handling</p>
        </div>

        <div class="feature-card">
            <h3>👥 User Management</h3>
            <p>Manage staff accounts with role-based access control</p>
        </div>

    </div>

    <div class="cta-buttons">
        <a href="${pageContext.request.contextPath}/login" class="btn-primary">Sign In</a>
        <a href="${pageContext.request.contextPath}/register" class="btn-secondary">Create Account</a>
    </div>

</div>

</body>
</html>