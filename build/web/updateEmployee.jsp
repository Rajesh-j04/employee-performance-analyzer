<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Employee</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
        }

        body {
            background: #f4f6fb;
            min-height: 100vh;
            padding: 30px;
            color: #1e293b;
        }

        h2 {
            text-align: center;
            color: #2563eb;
            margin-bottom: 15px;
        }

        .note {
            max-width: 600px;
            margin: 0 auto 20px;
            background: #eef2ff;
            padding: 12px 15px;
            border-left: 4px solid #2563eb;
            border-radius: 6px;
            color: #334155;
            font-size: 14px;
        }

        .container {
            max-width: 600px;
            margin: auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            font-size: 14px;
        }

        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 15px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 14px;
        }

        input:focus {
            outline: none;
            border-color: #2563eb;
            background: #f8fafc;
        }

        input[type="submit"] {
            width: 100%;
            background: #f59e0b;
            color: white;
            border: none;
            padding: 12px;
            font-size: 15px;
            font-weight: bold;
            border-radius: 6px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background: #d97706;
        }

        .success {
            background: #ecfdf5;
            color: #047857;
            border: 1px solid #a7f3d0;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
        }

        .error {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
        }

        .back {
            text-align: center;
            margin-top: 25px;
        }

        .back a {
            text-decoration: none;
            background: #2563eb;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: bold;
        }

        .back a:hover {
            background: #1d4ed8;
        }

        @media (max-width: 600px) {
            body {
                padding: 15px;
            }
        }
    </style>
</head>
<body>

<h2>Update Employee</h2>

<div class="note">
    Enter Employee ID and fill only the fields you want to update.
</div>

<div class="container">
    <form method="post">

        <label>Employee ID</label>
        <input type="number" name="id" placeholder="Enter employee ID">

        <label>New Name</label>
        <input type="text" name="name" placeholder="Optional">

        <label>New Department</label>
        <input type="text" name="dept" placeholder="Optional">

        <label>New Role</label>
        <input type="text" name="role" placeholder="Optional">

        <label>New Salary</label>
        <input type="number" name="salary" placeholder="Optional">

        <input type="submit" value="Update Employee">
    </form>

    <%
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String dept = request.getParameter("dept");
        String role = request.getParameter("role");
        String salary = request.getParameter("salary");

        if (id != null && name != null && dept != null && role != null && salary != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                    "root",
                    "2005"
                );

                StringBuilder sqlBuilder = new StringBuilder("UPDATE employee SET ");
                boolean first = true;

                if (!name.isEmpty()) {
                    sqlBuilder.append("emp_name=?");
                    first = false;
                }
                if (!dept.isEmpty()) {
                    if (!first) sqlBuilder.append(", ");
                    sqlBuilder.append("department=?");
                    first = false;
                }
                if (!role.isEmpty()) {
                    if (!first) sqlBuilder.append(", ");
                    sqlBuilder.append("role=?");
                    first = false;
                }
                if (!salary.isEmpty()) {
                    if (!first) sqlBuilder.append(", ");
                    sqlBuilder.append("salary=?");
                }

                sqlBuilder.append(" WHERE emp_id=?");

                PreparedStatement ps = con.prepareStatement(sqlBuilder.toString());

                int index = 1;
                if (!name.isEmpty()) ps.setString(index++, name);
                if (!dept.isEmpty()) ps.setString(index++, dept);
                if (!role.isEmpty()) ps.setString(index++, role);
                if (!salary.isEmpty()) ps.setInt(index++, Integer.parseInt(salary));

                ps.setInt(index, Integer.parseInt(id));

                int rows = ps.executeUpdate();

                if (rows > 0) {
                    out.println("<div class='success'>Employee Updated Successfully</div>");
                } else {
                    out.println("<div class='error'>Employee ID not found</div>");
                }

                con.close();

            } catch (Exception e) {
                out.println("<div class='error'>Error : " + e.getMessage() + "</div>");
            }
        }
    %>
</div>

<div class="back">
    <a href="home.jsp">← Back to Home</a>
</div>

</body>
</html>
