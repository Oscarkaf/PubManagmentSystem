<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Error - Pub Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/form.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css" />
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Pub Management - Error</h1>
        <div class="actions">
            <c:if test="${not empty sessionScope.user}">
                <span>Welcome, <c:out value="${sessionScope.user.name}" /> (<c:out value="${sessionScope.user.role}" />)</span>
            </c:if>
            <a href="${pageContext.request.contextPath}/">Home</a>
        </div>
    </header>

    <section class="content">
        <h2>An error occurred</h2>

        <c:if test="${not empty requestScope.error}">
            <div class="error-message">
                <c:out value="${requestScope.error}" />
            </div>
        </c:if>

        <c:if test="${not empty requestScope.message}">
            <div class="info">
                <c:out value="${requestScope.message}" />
            </div>
        </c:if>

        <c:if test="${not empty requestScope.validationErrors}">
            <div class="error">
                <strong>Validation problems:</strong>
                <ul>
                    <c:forEach var="ve" items="${requestScope.validationErrors}">
                        <li><c:out value="${ve}" /></li>
                    </c:forEach>
                </ul>
            </div>
        </c:if>

        <c:if test="${empty requestScope.error and empty requestScope.message and empty requestScope.validationErrors}">
            <div class="message">
                <p>Unknown error. Please try again or contact the system administrator.</p>
            </div>
        </c:if>

        <p><a href="${pageContext.request.contextPath}/dashboard">Return to Dashboard</a></p>
    </section>
</div>
</body>
</html>
