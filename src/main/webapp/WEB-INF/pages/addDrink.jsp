<%@ page import="com.pubmanagmentsystem.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Drink</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/style.css?v=5">
</head>
<body>

<div class="container">
    <h1>Add Drink</h1>

    <% if (error != null) { %>
        <p class="error"><%= error %></p>
    <% } %>

    <form action="<%=request.getContextPath()%>/addDrink" method="post">
        <label>Drink Name</label>
        <input type="text" name="name" required>

        <label>Price</label>
        <input type="number" step="0.01" name="price" required>

        <label>Stock</label>
        <input type="number" name="stock" required>

        <button type="submit" class="btn">Add Drink</button>
        <a class="btn" href="<%=request.getContextPath()%>/viewDrinks">Cancel</a>
    </form>
</div>

</body>
</html>