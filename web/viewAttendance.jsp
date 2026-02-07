<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>View Attendance</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
        }

        body {
            background: #f1f5f9;
            min-height: 100vh;
            padding: 30px;
            color: #1e293b;
        }

        h2 {
            text-align: center;
            color: #2563eb;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #64748b;
            margin-bottom: 25px;
            font-size: 14px;
        }

        .container {
            max-width: 900px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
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
            text-align: left;
            font-size: 14px;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #e2e8f0;
            font-size: 14px;
        }

        tr:hover {
            background: #f8fafc;
        }

        .present {
            color: #047857;
            font-weight: bold;
        }

        .absent {
            color: #b91c1c;
            font-weight: bold;
        }

        .no-data {
            text-align: center;
            padding: 20px;
            color: #64748b;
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

        @media (max-width: 768px) {
            body {
                padding: 15px;
            }

            table {
                font-size: 13px;
            }

            th, td {
                padding: 10px;
            }
        }
    </style>
</head>
<body>

<h2>Attendance Report</h2>
<div class="subtitle">Employee attendance details</div>

<div class="container">
    <table>
        <tr>
            <th>Attendance ID</th>
            <th>Employee ID</th>
            <th>Date</th>
            <th>Status</th>
        </tr>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                    "root",
                    "2005"
                );

                String sql = "SELECT * FROM attendance ORDER BY attendance_date DESC";
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(sql);

                boolean hasData = false;

                while (rs.next()) {
                    hasData = true;
        %>
        <tr>
            <td><%= rs.getInt("attendance_id") %></td>
            <td><%= rs.getInt("emp_id") %></td>
            <td><%= rs.getDate("attendance_date") %></td>
            <td class="<%= rs.getString("status").equals("Present") ? "present" : "absent" %>">
                <%= rs.getString("status") %>
            </td>
        </tr>
        <%
                }

                con.close();

                if (!hasData) {
        %>
        </table>
        <div class="no-data">No attendance records found</div>
        <%
                } else {
        %>
        </table>
        <%
                }

            } catch (Exception e) {
                out.println("<div class='no-data'>Error : " + e.getMessage() + "</div>");
            }
        %>
</div>

<div class="back">
    <a href="home.jsp">← Back to Dashboard</a>
</div>

</body>
</html>
