<%@ page import="com.pubmanagmentsystem.model.Drink" %>
<%@ page import="com.pubmanagmentsystem.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    boolean isAdmin = "admin".equalsIgnoreCase(user.getRole());
    Drink drink = (Drink) request.getAttribute("drink");

    if (drink == null) {
        response.sendRedirect(request.getContextPath() + "/viewDrinks");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title><%= isAdmin ? "Edit Drink" : "Update Stock" %></title>

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #0f172a, #1e293b, #334155);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .form-card {
            width: 500px;
            background: white;
            padding: 40px;
            border-radius: 30px;
            box-shadow: 0 25px 70px rgba(0,0,0,0.35);
        }

        h1 {
            text-align: center;
            margin-bottom: 25px;
            color: #0f172a;
        }

        label {
            display: block;
            margin-bottom: 6px;
            margin-top: 15px;
            font-weight: 700;
            color: #334155;
        }

        input {
            width: 100%;
            padding: 12px;
            border-radius: 12px;
            border: 1px solid #cbd5e1;
        }

        input[readonly] {
            background: #f1f5f9;
        }

        .btn {
            width: 100%;
            margin-top: 20px;
            padding: 12px;
            border-radius: 999px;
            border: none;
            font-weight: 700;
            cursor: pointer;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
        }

        .btn:hover {
            opacity: 0.9;
        }

        .cancel {
            display: block;
            text-align: center;
            margin-top: 12px;
            text-decoration: none;
            color: #2563eb;
            font-weight: 600;
        }
    </style>
</head>

<body>

<div class="form-card">
    <h1><%= isAdmin ? "Edit Drink" : "Update Stock" %></h1>

    <form action="<%=request.getContextPath()%>/updateDrink" method="post">

        <input type="hidden" name="id" value="<%= drink.getId() %>">

        <label>Drink Name</label>
        <input type="text" name="name" value="<%= drink.getName() %>" <%= isAdmin ? "" : "readonly" %>>

        <label>Price</label>
        <input type="number" step="0.01" name="price" value="<%= drink.getPrice() %>" <%= isAdmin ? "" : "readonly" %>>

        <label>Stock</label>
        <input type="number" name="stock" value="<%= drink.getStock() %>" required>

        <button type="submit" class="btn">Save Changes</button>

        <a class="cancel" href="<%=request.getContextPath()%>/viewDrinks">Cancel</a>
    </form>
</div>

</body>
</html>