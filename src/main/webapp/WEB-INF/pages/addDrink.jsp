<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Drink - Pub Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css">
</head>
<body>
<div class="container">
    <h1>Add New Drink</h1>

    <div class="error">${error}</div>
    <div class="message">${message}</div>

    <form action="${pageContext.request.contextPath}/drinks/add" method="post" class="form">
        <label for="name">Name</label>
        <input type="text" id="name" name="name" value="${param.name}" required>

        <label for="category">Category</label>
        <input type="text" id="category" name="category" value="${param.category}">

        <label for="price">Price</label>
        <input type="text" id="price" name="price" value="${param.price}" required>

        <label for="stock">Stock</label>
        <input type="number" id="stock" name="stock" value="${param.stock}" required>

        <div class="form-actions">
            <button type="submit">Add Drink</button>
            <a class="btn" href="${pageContext.request.contextPath}/dashboard">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>
