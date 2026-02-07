<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>View Employees</title>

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
            margin-bottom: 25px;
            color: #2563eb;
        }

        .container {
            max-width: 1100px;
            margin: auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        table th {
            background: #2563eb;
            color: #ffffff;
            padding: 12px;
            text-align: left;
            font-size: 15px;
        }

        table td {
            padding: 10px 12px;
            border-bottom: 1px solid #e5e7eb;
            font-size: 14px;
        }

        table tr:nth-child(even) {
            background: #f9fafb;
        }

        table tr:hover {
            background: #eef2ff;
        }

        .salary {
            font-weight: bold;
            color: #059669;
        }

        .employee-count {
            margin-top: 15px;
            font-weight: bold;
            color: #334155;
        }

        .no-data {
            text-align: center;
            padding: 20px;
            color: #64748b;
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

        @media (max-width: 768px) {
            body {
                padding: 15px;
            }

            table th,
            table td {
                font-size: 13px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Employee List</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Department</th>
            <th>Role</th>
            <th>Salary</th>
        </tr>

        <%
            int count = 0;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                    "root",
                    "2005"
                );

                String sql = "SELECT * FROM employee ORDER BY emp_id ASC";
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(sql);

                boolean hasData = false;

                while (rs.next()) {
                    hasData = true;
                    count++;
        %>
        <tr>
            <td><%= rs.getInt("emp_id") %></td>
            <td><%= rs.getString("emp_name") %></td>
            <td><%= rs.getString("department") %></td>
            <td><%= rs.getString("role") %></td>
            <td class="salary">₹ <%= rs.getInt("salary") %></td>
        </tr>
        <%
                }

                con.close();

                if (!hasData) {
        %>
        <tr>
            <td colspan="5" class="no-data">No employee records found</td>
        </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='5' class='no-data'>Error : " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>

    <%
        if (count > 0) {
            out.println("<div class='employee-count'>Total Employees : " + count + "</div>");
        }
    %>

    <div class="back-link">
        <a href="home.jsp">← Back to Dashboard</a>
    </div>
</div>

</body>
</html>
