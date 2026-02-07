<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Delete Employee</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
        }

        body {
            background: #f8fafc;
            min-height: 100vh;
            padding: 30px;
            color: #1e293b;
        }

        h2 {
            text-align: center;
            color: #dc2626;
            margin-bottom: 20px;
        }

        .warning {
            max-width: 500px;
            margin: 0 auto 20px;
            background: #fff7ed;
            border-left: 5px solid #f59e0b;
            padding: 12px 15px;
            border-radius: 6px;
            color: #7c2d12;
            font-size: 14px;
        }

        .container {
            max-width: 500px;
            margin: auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            font-size: 14px;
        }

        input[type="number"] {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 15px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 14px;
        }

        input[type="number"]:focus {
            outline: none;
            border-color: #dc2626;
            background: #fef2f2;
        }

        input[type="submit"] {
            width: 100%;
            background: #dc2626;
            color: white;
            border: none;
            padding: 12px;
            font-size: 15px;
            font-weight: bold;
            border-radius: 6px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background: #b91c1c;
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
    </style>
</head>
<body>

<h2>Delete Employee</h2>

<div class="warning">
    ⚠️ This action is permanent. Once deleted, employee data cannot be recovered.
</div>

<div class="container">
    <form method="post">
        <label>Employee ID</label>
        <input type="number" name="emp_id" placeholder="Enter employee ID" required>

        <input type="submit" value="Delete Employee">
    </form>

<%
    String empIdStr = request.getParameter("emp_id");

    if (empIdStr != null) {
        try {
            int empId = Integer.parseInt(empIdStr);

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                "root",
                "2005"
            );

            // 🔴 STEP 1: Delete child table records FIRST
            PreparedStatement ps1 = con.prepareStatement(
                "DELETE FROM attendance WHERE emp_id=?");
            ps1.setInt(1, empId);
            ps1.executeUpdate();

            PreparedStatement ps2 = con.prepareStatement(
                "DELETE FROM task WHERE emp_id=?");
            ps2.setInt(1, empId);
            ps2.executeUpdate();

            PreparedStatement ps3 = con.prepareStatement(
                "DELETE FROM performance WHERE emp_id=?");
            ps3.setInt(1, empId);
            ps3.executeUpdate();

            PreparedStatement ps4 = con.prepareStatement(
                "DELETE FROM project WHERE emp_id=?");
            ps4.setInt(1, empId);
            ps4.executeUpdate();

            // 🟢 STEP 2: Delete employee (PARENT)
            PreparedStatement ps5 = con.prepareStatement(
                "DELETE FROM employee WHERE emp_id=?");
            ps5.setInt(1, empId);

            int rows = ps5.executeUpdate();

            if (rows > 0) {
                out.println("<div class='success'>Employee Deleted Successfully</div>");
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
