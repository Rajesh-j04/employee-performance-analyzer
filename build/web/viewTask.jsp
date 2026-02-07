<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>View Tasks</title>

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
            max-width: 1000px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }

        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 15px;
            margin-bottom: 25px;
        }

        .stat-box {
            background: #f8fafc;
            padding: 18px;
            border-radius: 8px;
            text-align: center;
            border: 1px solid #e2e8f0;
        }

        .stat-value {
            font-size: 26px;
            font-weight: bold;
            color: #2563eb;
        }

        .stat-label {
            font-size: 13px;
            color: #64748b;
            margin-top: 5px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #e2e8f0;
            text-align: center;
            font-size: 14px;
        }

        th {
            background: #2563eb;
            color: white;
        }

        tr:nth-child(even) {
            background: #f8fafc;
        }

        .status-assigned {
            color: #2563eb;
            font-weight: bold;
        }

        .status-completed {
            color: #16a34a;
            font-weight: bold;
        }

        .status-delayed {
            color: #dc2626;
            font-weight: bold;
        }

        .no-data {
            margin-top: 20px;
            text-align: center;
            color: #64748b;
            font-size: 15px;
        }

        .back {
            text-align: center;
            margin-top: 30px;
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

            table, th, td {
                font-size: 13px;
            }
        }
    </style>
</head>
<body>

<h2>Task List</h2>
<div class="subtitle">View all assigned employee tasks</div>

<div class="container">

<%
    int totalTasks = 0;
    int assignedCount = 0;
    int completedCount = 0;
    int delayedCount = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/employee_performance_analyzer",
            "root",
            "2005"
        );

        // ✅ FIXED SQL (alias name changed)
        String statSql =
            "SELECT COUNT(*) as total, " +
            "SUM(CASE WHEN status='Assigned' THEN 1 ELSE 0 END) as assigned, " +
            "SUM(CASE WHEN status='Completed' THEN 1 ELSE 0 END) as completed, " +
            "SUM(CASE WHEN status='Delayed' THEN 1 ELSE 0 END) as delayed_count " +
            "FROM task";

        Statement statStmt = con.createStatement();
        ResultSet statRs = statStmt.executeQuery(statSql);

        if (statRs.next()) {
            totalTasks = statRs.getInt("total");
            assignedCount = statRs.getInt("assigned");
            completedCount = statRs.getInt("completed");
            delayedCount = statRs.getInt("delayed_count");
        }
%>

<div class="stats">
    <div class="stat-box">
        <div class="stat-value"><%= totalTasks %></div>
        <div class="stat-label">Total Tasks</div>
    </div>
    <div class="stat-box">
        <div class="stat-value"><%= assignedCount %></div>
        <div class="stat-label">Assigned</div>
    </div>
    <div class="stat-box">
        <div class="stat-value"><%= completedCount %></div>
        <div class="stat-label">Completed</div>
    </div>
    <div class="stat-box">
        <div class="stat-value"><%= delayedCount %></div>
        <div class="stat-label">Delayed</div>
    </div>
</div>

<table>
    <tr>
        <th>Task ID</th>
        <th>Employee ID</th>
        <th>Task Name</th>
        <th>Deadline</th>
        <th>Status</th>
    </tr>

<%
        String sql = "SELECT * FROM task ORDER BY deadline";
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery(sql);

        boolean hasData = false;
        while (rs.next()) {
            hasData = true;
            String status = rs.getString("status");
            String statusClass = "";

            if ("Assigned".equals(status)) statusClass = "status-assigned";
            else if ("Completed".equals(status)) statusClass = "status-completed";
            else if ("Delayed".equals(status)) statusClass = "status-delayed";
%>
    <tr>
        <td><%= rs.getInt("task_id") %></td>
        <td><%= rs.getInt("emp_id") %></td>
        <td><%= rs.getString("task_name") %></td>
        <td><%= rs.getDate("deadline") %></td>
        <td class="<%= statusClass %>"><%= status %></td>
    </tr>
<%
        }

        con.close();

        if (!hasData) {
%>
</table>
<div class="no-data">No tasks found</div>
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
