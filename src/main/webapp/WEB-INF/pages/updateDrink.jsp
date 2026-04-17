<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Drink - Pub Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/table.css">
</head>
<body>
<div class="container">
    <h1>Update Drink</h1>

    <div class="error">${error}</div>
    <div class="message">${message}</div>

    <form action="${pageContext.request.contextPath}/drinks/update" method="post" class="form">
        <input type="hidden" name="id" value="${drink.id}" />

        <label for="name">Name</label>
        <input type="text" id="name" name="name" value="${drink.name}" required />

        <label for="category">Category</label>
        <input type="text" id="category" name="category" value="${drink.category}" />

        <label for="price">Price</label>
        <input type="text" id="price" name="price" value="${drink.price}" required />

        <label for="stock">Stock</label>
        <input type="number" id="stock" name="stock" value="${drink.stock}" required />

        <div class="form-actions">
            <button type="submit">Save</button>
            <a class="btn" href="${pageContext.request.contextPath}/drinks/view">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>
