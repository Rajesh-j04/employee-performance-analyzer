<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Employee</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
        }zx

        body {
            background: #f4f6fb;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #1e293b;
        }

        .container {
            width: 100%;
            max-width: 600px;
            padding: 20px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #2563eb;
        }

        form {
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }

        form p {
            margin-bottom: 6px;
            font-weight: bold;
            color: #334155;
        }

        form input[type="text"],
        form input[type="number"] {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 18px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 15px;
        }

        form input:focus {
            outline: none;
            border-color: #2563eb;
            background: #f8fafc;
        }

        form input[type="submit"] {
            width: 100%;
            padding: 12px;
            background: #2563eb;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        form input[type="submit"]:hover {
            background: #1d4ed8;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            padding: 12px;
            border-radius: 6px;
            margin-top: 20px;
            text-align: center;
            font-weight: bold;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            padding: 12px;
            border-radius: 6px;
            margin-top: 20px;
            text-align: center;
            font-weight: bold;
        }

        .back-link {
            text-align: center;
            margin-top: 25px;
        }

        .back-link a {
            text-decoration: none;
            background: #2563eb;
            color: #ffffff;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: bold;
        }

        .back-link a:hover {
            background: #1d4ed8;
        }

        @media (max-width: 480px) {
            form {
                padding: 20px;
            }
        }
    </style>
</head>
<body>

<div class="container">

    <h2>Add Employee</h2>

    <form method="post">
        <p>Name</p>
        <input type="text" name="name" required placeholder="Enter employee name">

        <p>Department</p>
        <input type="text" name="dept" required placeholder="Enter department">

        <p>Role</p>
        <input type="text" name="role" required placeholder="Enter job role">

        <p>Salary</p>
        <input type="number" name="salary" required placeholder="Enter salary">

        <input type="submit" value="Add Employee">
    </form>

    <%
        String name = request.getParameter("name");
        String dept = request.getParameter("dept");
        String role = request.getParameter("role");
        String salary = request.getParameter("salary");

        if (name != null && dept != null && role != null && salary != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                    "root",
                    "2005"
                );

                String sql = "INSERT INTO employee(emp_name, department, role, salary) VALUES (?,?,?,?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, dept);
                ps.setString(3, role);
                ps.setInt(4, Integer.parseInt(salary));

                int i = ps.executeUpdate();

                if (i > 0) {
                    out.println("<div class='success'>Employee Added Successfully</div>");
                }

                con.close();
            } catch (Exception e) {
                out.println("<div class='error'>Error : " + e.getMessage() + "</div>");
            }
        }
    %>

    <div class="back-link">
        <a href="home.jsp">← Back to Dashboard</a>
    </div>

</div>

</body>
</html>
