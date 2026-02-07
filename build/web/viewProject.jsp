<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>View Projects</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family: Arial, Helvetica, sans-serif;
        }

        body{
            background:#f1f5f9;
            min-height:100vh;
            padding:30px;
            color:#1e293b;
        }

        h2{
            text-align:center;
            color:#2563eb;
            margin-bottom:8px;
        }

        .subtitle{
            text-align:center;
            color:#64748b;
            margin-bottom:25px;
            font-size:14px;
        }

        .container{
            max-width:1000px;
            margin:auto;
            background:#fff;
            padding:25px;
            border-radius:10px;
            box-shadow:0 8px 20px rgba(0,0,0,0.08);
        }

        .stats{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(180px,1fr));
            gap:15px;
            margin-bottom:25px;
        }

        .stat-box{
            background:#f8fafc;
            padding:18px;
            border-radius:8px;
            text-align:center;
            border:1px solid #e2e8f0;
        }

        .stat-value{
            font-size:26px;
            font-weight:bold;
            color:#2563eb;
        }

        .stat-label{
            font-size:13px;
            color:#64748b;
            margin-top:5px;
        }

        table{
            width:100%;
            border-collapse:collapse;
            margin-top:10px;
        }

        th,td{
            padding:12px;
            border:1px solid #e2e8f0;
            text-align:center;
            font-size:14px;
        }

        th{
            background:#2563eb;
            color:#fff;
        }

        tr:nth-child(even){
            background:#f8fafc;
        }

        .status-started{color:#2563eb;font-weight:bold;}
        .status-in-progress{color:#f59e0b;font-weight:bold;}
        .status-completed{color:#16a34a;font-weight:bold;}
        .status-delayed{color:#dc2626;font-weight:bold;}

        .no-data{
            margin-top:20px;
            text-align:center;
            color:#64748b;
            font-size:15px;
        }

        .back{
            text-align:center;
            margin-top:30px;
        }

        .back a{
            text-decoration:none;
            background:#2563eb;
            color:#fff;
            padding:10px 18px;
            border-radius:6px;
            font-weight:bold;
        }

        .back a:hover{
            background:#1d4ed8;
        }
    </style>
</head>

<body>

<h2>Project List</h2>
<div class="subtitle">View all assigned employee projects</div>

<div class="container">

<%
    int totalProjects = 0;
    int startedCount = 0;
    int inProgressCount = 0;
    int completedCount = 0;
    int delayedCount = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/employee_performance_analyzer",
            "root",
            "2005"
        );

        /* ✅ STAT QUERY – SAME PATTERN AS viewTask.jsp */
        String statSql =
            "SELECT COUNT(*) AS total, " +
            "SUM(CASE WHEN status='Started' THEN 1 ELSE 0 END) AS started, " +
            "SUM(CASE WHEN status='In Progress' THEN 1 ELSE 0 END) AS in_progress, " +
            "SUM(CASE WHEN status='Completed' THEN 1 ELSE 0 END) AS completed, " +
            "SUM(CASE WHEN status='Delayed' THEN 1 ELSE 0 END) AS delayed_count " +
            "FROM project";

        Statement statStmt = con.createStatement();
        ResultSet statRs = statStmt.executeQuery(statSql);

        if(statRs.next()){
            totalProjects = statRs.getInt("total");
            startedCount = statRs.getInt("started");
            inProgressCount = statRs.getInt("in_progress");
            completedCount = statRs.getInt("completed");
            delayedCount = statRs.getInt("delayed_count");
        }
%>

<div class="stats">
    <div class="stat-box">
        <div class="stat-value"><%= totalProjects %></div>
        <div class="stat-label">Total Projects</div>
    </div>
    <div class="stat-box">
        <div class="stat-value"><%= startedCount %></div>
        <div class="stat-label">Started</div>
    </div>
    <div class="stat-box">
        <div class="stat-value"><%= inProgressCount %></div>
        <div class="stat-label">In Progress</div>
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
        <th>Project ID</th>
        <th>Employee ID</th>
        <th>Project Name</th>
        <th>Start Date</th>
        <th>End Date</th>
        <th>Status</th>
    </tr>

<%
        /* ✅ TABLE QUERY – SEPARATE STATEMENT (LIKE viewTask.jsp) */
        String sql = "SELECT * FROM project ORDER BY start_date";
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery(sql);

        boolean hasData = false;
        while(rs.next()){
            hasData = true;
            String status = rs.getString("status");
            String cls = "";

            if("Started".equals(status)) cls="status-started";
            else if("In Progress".equals(status)) cls="status-in-progress";
            else if("Completed".equals(status)) cls="status-completed";
            else if("Delayed".equals(status)) cls="status-delayed";
%>
    <tr>
        <td><%= rs.getInt("project_id") %></td>
        <td><%= rs.getInt("emp_id") %></td>
        <td><%= rs.getString("project_name") %></td>
        <td><%= rs.getDate("start_date") %></td>
        <td><%= rs.getDate("end_date") %></td>
        <td class="<%= cls %>"><%= status %></td>
    </tr>
<%
        }

        con.close();

        if(!hasData){
%>
</table>
<div class="no-data">No projects found</div>
<%
        } else {
%>
</table>
<%
        }

    } catch(Exception e){
        out.println("<div class='no-data'>Error : " + e.getMessage() + "</div>");
    }
%>

</div>

<div class="back">
    <a href="home.jsp">← Back to Dashboard</a>
</div>

</body>
</html>
