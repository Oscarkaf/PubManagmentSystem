<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password - Pub Management</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/style.css?v=5">
    <style>
        .container { max-width: 500px; margin: 40px auto; }
        .info-message {
            background: #e3f2fd;
            color: #1565c0;
            padding: 15px;
            border-radius: 6px;
            border: 1px solid #bbdefb;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Forgot Your Password?</h1>

    <div class="info-message">
        <strong>Note:</strong> Password reset functionality is not yet implemented.
        <br><br>
        For demo purposes, use these accounts:
        <br>• Admin: admin@example.com (blank password)
        <br>• User: john@example.com (blank password)
        <br>• User: jane@example.com (blank password)
    </div>

    <div style="text-align: center; margin-top: 30px;">
        <a href="${pageContext.request.contextPath}/login" class="btn-primary">Back to Login</a>
        <a href="${pageContext.request.contextPath}/" class="btn-secondary" style="margin-left: 10px;">Home</a>
    </div>
</div>

</body>
</html>