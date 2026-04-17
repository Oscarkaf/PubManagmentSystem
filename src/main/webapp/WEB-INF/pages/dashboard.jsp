<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Pub Management</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/table.css">

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #0f172a;
            color: #e2e8f0;
        }

        .container {
            padding: 20px 40px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #1e293b;
            padding: 15px 25px;
            border-radius: 12px;
            margin-bottom: 20px;
        }

        .header h1 {
            margin: 0;
            font-size: 22px;
        }

        .actions span {
            margin-right: 15px;
            font-size: 14px;
            color: #94a3b8;
        }

        .actions a {
            color: #f87171;
            text-decoration: none;
            font-weight: bold;
        }

        .controls {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .search-form input {
            padding: 8px 12px;
            border-radius: 8px;
            border: none;
            outline: none;
            margin-right: 10px;
        }

        .search-form button {
            padding: 8px 16px;
            border: none;
            border-radius: 8px;
            background: #3b82f6;
            color: white;
            cursor: pointer;
        }

        .btn {
            padding: 10px 16px;
            border-radius: 8px;
            background: #10b981;
            color: white;
            text-decoration: none;
            font-weight: bold;
        }

        .content h2 {
            margin-bottom: 15px;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
            background: #1e293b;
            border-radius: 12px;
            overflow: hidden;
        }

        .table th {
            background: #334155;
            padding: 12px;
            text-align: left;
            font-size: 14px;
        }

        .table td {
            padding: 12px;
            border-top: 1px solid #334155;
        }

        .table tr:hover {
            background: #273449;
        }

        .table a {
            color: #60a5fa;
            text-decoration: none;
            margin-right: 10px;
        }

        .table button {
            background: #ef4444;
            border: none;
            padding: 6px 10px;
            border-radius: 6px;
            color: white;
            cursor: pointer;
        }

    </style>
</head>

<body>

<div class="container">

    <header class="header">
        <h1>🍺 Pub Dashboard</h1>
        <div class="actions">
            <c:if test="${not empty sessionScope.user}">
                <span>
                    Welcome, 
                    <c:out value="${sessionScope.user.name}" />
                    (<c:out value="${sessionScope.user.role}" />)
                </span>
            </c:if>
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </div>
    </header>

    <section class="controls">
        <form action="${pageContext.request.contextPath}/drinks/search" method="get" class="search-form">
            <input type="text" name="q" placeholder="Search drinks..." value="${param.q}">
            <button type="submit">Search</button>
        </form>

        <c:if test="${not empty sessionScope.user and sessionScope.user.role eq 'admin'}">
            <a class="btn" href="${pageContext.request.contextPath}/drinks/add">+ Add Drink</a>
        </c:if>
    </section>

    <section class="content">
        <h2>Available Drinks</h2>

        <table class="table">
            <thead>
            <tr>
                <th>#</th>
                <th>Name</th>
                <th>Category</th>
                <th>Price</th>
                <th>Stock</th>
                <c:if test="${not empty sessionScope.user and sessionScope.user.role eq 'admin'}">
                    <th>Actions</th>
                </c:if>
            </tr>
            </thead>

            <tbody>
            <c:if test="${not empty requestScope.drinks}">
                <c:forEach var="d" items="${requestScope.drinks}">
                    <tr>
                        <td><c:out value="${d.id}" /></td>
                        <td><c:out value="${d.name}" /></td>
                        <td><c:out value="${d.category}" /></td>
                        <td>$<c:out value="${d.price}" /></td>
                        <td><c:out value="${d.stock}" /></td>

                        <c:choose>
                            <c:when test="${not empty sessionScope.user and sessionScope.user.role eq 'admin'}">
                                <td>
                                    <a href="${pageContext.request.contextPath}/drinks/update?id=${d.id}">Edit</a>

                                    <form action="${pageContext.request.contextPath}/drinks/delete" method="post" style="display:inline">
                                        <input type="hidden" name="id" value="${d.id}">
                                        <button type="submit" onclick="return confirm('Delete this drink?');">Delete</button>
                                    </form>
                                </td>
                            </c:when>
                        </c:choose>

                    </tr>
                </c:forEach>
            </c:if>

            <c:if test="${empty requestScope.drinks}">
                <tr>
                    <c:choose>
                        <c:when test="${not empty sessionScope.user and sessionScope.user.role eq 'admin'}">
                            <td colspan="6">No drinks found</td>
                        </c:when>
                        <c:otherwise>
                            <td colspan="5">No drinks found</td>
                        </c:otherwise>
                    </c:choose>
                </tr>
            </c:if>

            </tbody>
        </table>

    </section>

    <c:out value="JSTL is working" />

</div>

</body>
</html>