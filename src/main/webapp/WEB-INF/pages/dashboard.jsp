<%@ page import="com.pubmanagmentsystem.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Dashboard</title>

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            min-height: 100vh;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #0f172a, #1e293b, #334155);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .dashboard-card {
            width: 820px;
            background: white;
            padding: 45px;
            border-radius: 30px;
            box-shadow: 0 25px 70px rgba(0,0,0,0.35);
            text-align: center;
        }

        .badge {
            display: inline-block;
            background: #dbeafe;
            color: #2563eb;
            padding: 8px 18px;
            border-radius: 999px;
            font-weight: 800;
            margin-bottom: 18px;
        }

        h1 {
            font-size: 38px;
            margin-bottom: 12px;
            color: #0f172a;
        }

        p {
            color: #64748b;
            font-size: 17px;
            margin-bottom: 30px;
        }

        .search-box {
            background: #f8fafc;
            padding: 25px;
            border-radius: 22px;
            margin-bottom: 28px;
            border: 1px solid #e2e8f0;
        }

        .search-box h3 {
            color: #2563eb;
            margin-bottom: 16px;
        }

        .search-form {
            display: flex;
            gap: 12px;
        }

        .search-form input {
            flex: 1;
            padding: 14px;
            border-radius: 14px;
            border: 1px solid #cbd5e1;
            font-size: 15px;
        }

        .search-form button {
            padding: 14px 26px;
            border: none;
            border-radius: 999px;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
            font-weight: 800;
            cursor: pointer;
        }

        .actions {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 22px;
        }

        .action-box {
            text-decoration: none;
            padding: 32px 25px;
            border-radius: 24px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            transition: 0.25s;
            color: #0f172a;
        }

        .action-box:hover {
            transform: translateY(-6px);
            box-shadow: 0 18px 40px rgba(15,23,42,0.16);
            border-color: #2563eb;
        }

        .icon {
            font-size: 38px;
            margin-bottom: 14px;
        }

        .action-box h3 {
            color: #2563eb;
            margin-bottom: 10px;
            font-size: 22px;
        }

        .action-box span {
            color: #64748b;
            font-size: 15px;
        }

        .logout {
            background: linear-gradient(135deg, #ef4444, #dc2626);
        }

        .logout h3,
        .logout span {
            color: white;
        }
    </style>
</head>

<body>

<div class="dashboard-card">
    <div class="badge">Employee Access</div>

    <h1>Welcome, <%= user.getName() %></h1>
    <p>You can search drinks and update stock levels only.</p>

    <div class="search-box">
        <h3>Search Drink</h3>

        <form class="search-form" action="<%=request.getContextPath()%>/searchDrink" method="get">
            <input type="text" name="keyword" placeholder="Enter drink name..." required>
            <button type="submit">Search</button>
        </form>
    </div>

    <div class="actions">
        <a class="action-box" href="<%=request.getContextPath()%>/viewDrinks">
            <div class="icon">🍹</div>
            <h3>View Drinks</h3>
            <span>Open drinks list and update stock.</span>
        </a>

        <a class="action-box logout" href="<%=request.getContextPath()%>/logout">
            <div class="icon">🚪</div>
            <h3>Logout</h3>
            <span>Safely exit your employee account.</span>
        </a>
    </div>
</div>

</body>
</html>