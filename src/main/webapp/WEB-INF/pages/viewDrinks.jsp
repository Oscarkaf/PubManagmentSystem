<%@ page import="java.util.List" %>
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
    List<Drink> drinks = (List<Drink>) request.getAttribute("drinks");
    String keyword = request.getAttribute("keyword") == null ? "" : request.getAttribute("keyword").toString();
%>

<!DOCTYPE html>
<html>
<head>
    <title>View Drinks</title>

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #0f172a, #1e293b, #334155);
            padding: 40px;
        }

        .container {
            max-width: 1100px;
            margin: auto;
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

        .search-form {
            display: flex;
            gap: 10px;
            margin-bottom: 25px;
        }

        .search-form input {
            flex: 1;
            padding: 12px;
            border-radius: 12px;
            border: 1px solid #cbd5e1;
        }

        .btn {
            padding: 12px 18px;
            border-radius: 999px;
            border: none;
            text-decoration: none;
            font-weight: 700;
            cursor: pointer;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
        }

        .btn:hover {
            opacity: 0.9;
        }

        .danger {
            background: linear-gradient(135deg, #ef4444, #dc2626);
        }

        .small {
            padding: 8px 12px;
            font-size: 13px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th {
            background: #2563eb;
            color: white;
            padding: 12px;
        }

        td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #e5e7eb;
        }

        tr:hover {
            background: #f1f5f9;
        }

        .top-actions {
            margin-bottom: 15px;
        }

        .back-btn {
            margin-top: 20px;
            display: inline-block;
        }
    </style>
</head>

<body>

<div class="container">
    <h1>Drinks</h1>

    <form action="<%=request.getContextPath()%>/searchDrink" method="get" class="search-form">
        <input type="text" name="keyword" placeholder="Search drinks..." value="<%= keyword %>">
        <button type="submit" class="btn">Search</button>
        <a class="btn" href="<%=request.getContextPath()%>/viewDrinks">Reset</a>
    </form>

    <% if (isAdmin) { %>
        <div class="top-actions">
            <a class="btn" href="<%=request.getContextPath()%>/addDrink">Add Drink</a>
        </div>
    <% } %>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Drink Name</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Action</th>
        </tr>
        </thead>

        <tbody>
        <% if (drinks != null && !drinks.isEmpty()) {
            for (Drink drink : drinks) { %>
                <tr>
                    <td><%= drink.getId() %></td>
                    <td><%= drink.getName() %></td>
                    <td><%= drink.getPrice() %></td>
                    <td><%= drink.getStock() %></td>
                    <td>
                        <a class="btn small" href="<%=request.getContextPath()%>/updateDrink?id=<%=drink.getId()%>">
                            <%= isAdmin ? "Edit" : "Update Stock" %>
                        </a>

                        <% if (isAdmin) { %>
                            <a class="btn small danger"
                               href="<%=request.getContextPath()%>/deleteDrink?id=<%=drink.getId()%>"
                               onclick="return confirm('Delete this drink?');">
                                Delete
                            </a>
                        <% } %>
                    </td>
                </tr>
        <%  }
        } else { %>
            <tr>
                <td colspan="5">No drinks found.</td>
            </tr>
        <% } %>
        </tbody>
    </table>

    <br>

    <% if (isAdmin) { %>
        <a class="btn back-btn" href="<%=request.getContextPath()%>/dashboard">Back to Admin Dashboard</a>
    <% } else { %>
        <a class="btn back-btn" href="<%=request.getContextPath()%>/dashboard">Back to Employee Dashboard</a>
    <% } %>
</div>

</body>
</html>