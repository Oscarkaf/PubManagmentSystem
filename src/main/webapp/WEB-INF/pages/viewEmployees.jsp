<%@ page import="java.util.List" %>
<%@ page import="com.pubmanagmentsystem.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null || !"admin".equalsIgnoreCase(currentUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    List<User> employees = (List<User>) request.getAttribute("employees");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Employees</title>

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #111827, #1e293b, #334155);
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

        .top-actions {
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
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
            margin-top: 15px;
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

        .back-btn {
            margin-top: 20px;
            display: inline-block;
        }
    </style>
</head>

<body>

<div class="container">
    <h1>Manage Employees</h1>

    <div class="top-actions">
        <a class="btn" href="<%=request.getContextPath()%>/addEmployee">Add Employee</a>
        <a class="btn" href="<%=request.getContextPath()%>/dashboard">Back</a>
    </div>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Employee Name</th>
            <th>Email</th>
            <th>Role</th>
            <th>Action</th>
        </tr>
        </thead>

        <tbody>
        <% if (employees != null && !employees.isEmpty()) {
            for (User employee : employees) { %>
                <tr>
                    <td><%= employee.getId() %></td>
                    <td><%= employee.getName() %></td>
                    <td><%= employee.getEmail() %></td>
                    <td><%= employee.getRole() %></td>
                    <td>
                        <a class="btn small danger"
                           href="<%=request.getContextPath()%>/deleteEmployee?id=<%=employee.getId()%>"
                           onclick="return confirm('Delete this employee?');">
                            Delete
                        </a>
                    </td>
                </tr>
        <%  }
        } else { %>
            <tr>
                <td colspan="5">No employees found.</td>
            </tr>
        <% } %>
        </tbody>
    </table>

</div>

</body>
</html>