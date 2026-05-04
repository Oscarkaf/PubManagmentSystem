<%@ page import="com.pubmanagmentsystem.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    if (!"admin".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/dashboard");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            min-height: 100vh;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #111827, #1e293b, #334155);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .dashboard-card {
            width: 820px;
            background: white;
            padding: 45px;
            border-radius: 30px;
            text-align: center;
            box-shadow: 0 25px 70px rgba(0,0,0,0.35);
        }

        .badge {
            display: inline-block;
            background: #ede9fe;
            color: #7c3aed;
            padding: 9px 20px;
            border-radius: 999px;
            font-weight: 800;
            margin-bottom: 18px;
        }

        h1 {
            font-size: 40px;
            color: #0f172a;
            margin-bottom: 10px;
        }

        p {
            color: #64748b;
            font-size: 17px;
            margin-bottom: 35px;
        }

        .actions {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
        }

        .action-box {
            text-decoration: none;
            padding: 42px 28px;
            border-radius: 26px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            color: #0f172a;
            transition: 0.25s ease;
        }

        .action-box:hover {
            transform: translateY(-6px);
            box-shadow: 0 18px 40px rgba(15,23,42,0.16);
            border-color: #7c3aed;
        }

        .icon {
            font-size: 44px;
            margin-bottom: 16px;
        }

        .action-box h3 {
            color: #2563eb;
            margin-bottom: 10px;
            font-size: 24px;
        }

        .action-box span {
            color: #64748b;
            font-size: 15px;
            line-height: 1.5;
        }

        .logout {
            display: inline-block;
            margin-top: 30px;
            padding: 13px 32px;
            border-radius: 999px;
            text-decoration: none;
            color: white;
            font-weight: 800;
            background: linear-gradient(135deg, #ef4444, #dc2626);
            box-shadow: 0 12px 25px rgba(239,68,68,0.35);
        }
    </style>
</head>

<body>

<div class="dashboard-card">
    <div class="badge">Admin Access</div>

    <h1>Welcome, <%= user.getName() %></h1>
    <p>Select what you want to manage.</p>

    <div class="actions">
        <a class="action-box" href="<%=request.getContextPath()%>/viewEmployees">
            <div class="icon">👥</div>
            <h3>Manage Employees</h3>
            <span>Add, view, and delete employee accounts.</span>
        </a>

        <a class="action-box" href="<%=request.getContextPath()%>/viewDrinks">
            <div class="icon">🍹</div>
            <h3>Manage Drinks</h3>
            <span>Add, edit, delete, search, and update drink stock.</span>
        </a>
    </div>

    <a class="logout" href="<%=request.getContextPath()%>/logout">Logout</a>
</div>

</body>
</html>