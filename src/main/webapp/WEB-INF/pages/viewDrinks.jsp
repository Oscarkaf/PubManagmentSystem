<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Drinks - Pub Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/table.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/form.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Drinks</h1>
        <div class="actions">
            <c:if test="${not empty sessionScope.user}">
                <span>Welcome, <c:out value="${sessionScope.user.name}" /> (<c:out value="${sessionScope.user.role}" />)</span>
            </c:if>
            <a href="${pageContext.request.contextPath}/dashboard">Back to Dashboard</a>
        </div>
    </header>

    <c:if test="${not empty requestScope.message}">
        <div class="message"><c:out value="${requestScope.message}" /></div>
    </c:if>
    <c:if test="${not empty requestScope.error}">
        <div class="error"><c:out value="${requestScope.error}" /></div>
    </c:if>

    <section class="controls">
        <form action="${pageContext.request.contextPath}/drinks/search" method="get" class="search-form">
            <input type="text" name="q" placeholder="Search drinks" value="${param.q}">
            <button type="submit">Search</button>
        </form>

        <c:if test="${not empty sessionScope.user and sessionScope.user.role eq 'admin'}">
            <a class="btn" href="${pageContext.request.contextPath}/drinks/add">Add New Drink</a>
        </c:if>
    </section>

    <section class="content">
                <c:if test="${not empty param.q}">
                    <p>Showing results for: <strong><c:out value="${param.q}" /></strong></p>
                </c:if>
        <table class="table">
            <thead>
            <tr>
                <th>#</th>
                <th>Name</th>
                <th>Category</th>
                <th>Price</th>
                <th>Stock</th>
                        <c:if test="${not empty sessionScope.user and sessionScope.user.role eq 'admin'}"><th>Actions</th></c:if>
            </tr>
            </thead>
            <tbody>
                        <c:if test="${not empty requestScope.drinks}">
                            <c:forEach var="d" items="${requestScope.drinks}">
                                <tr>
                                    <td><c:out value="${d.id}" /></td>
                                    <td><c:out value="${d.name}" /></td>
                                    <td><c:out value="${d.category}" /></td>
                                    <td><c:out value="${d.price}" /></td>
                                    <td><c:out value="${d.stock}" /></td>
                                    <c:if test="${not empty sessionScope.user and sessionScope.user.role eq 'admin'}">
                                        <td>
                                            <a href="${pageContext.request.contextPath}/drinks/update?id=${d.id}">Edit</a>
                                            <form action="${pageContext.request.contextPath}/drinks/delete" method="post" style="display:inline">
                                                <input type="hidden" name="id" value="${d.id}">
                                                <button type="submit" onclick="return confirm('Delete this drink?');">Delete</button>
                                            </form>
                                        </td>
                                    </c:if>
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
    <!-- temporary JSTL test -->
    <c:out value="JSTL is working" />
</div>
</body>
</html>
