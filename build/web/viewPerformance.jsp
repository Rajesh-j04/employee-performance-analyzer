<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>View Performance</title>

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
            padding:20px;
        }

        .container{
            max-width:1100px;
            margin:auto;
            background:#ffffff;
            padding:25px;
            border-radius:10px;
            box-shadow:0 8px 20px rgba(0,0,0,0.1);
        }

        h2{
            text-align:center;
            color:#2563eb;
            margin-bottom:8px;
        }

        .subtitle{
            text-align:center;
            font-size:14px;
            color:#64748b;
            margin-bottom:20px;
        }

        .stats{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(200px,1fr));
            gap:15px;
            margin-bottom:25px;
        }

        .stat-box{
            background:#f8fafc;
            padding:15px;
            border-radius:8px;
            text-align:center;
            border:1px solid #e2e8f0;
        }

        .stat-value{
            font-size:22px;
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
            margin-top:15px;
        }

        th{
            background:#2563eb;
            color:white;
            padding:12px;
            text-align:left;
            font-size:14px;
        }

        td{
            padding:12px;
            border-bottom:1px solid #e2e8f0;
            font-size:14px;
        }

        tr:hover{
            background:#f1f5f9;
        }

        .low{
            color:#166534;
            background:#dcfce7;
            padding:4px 10px;
            border-radius:20px;
            font-weight:bold;
        }

        .medium{
            color:#854d0e;
            background:#fef9c3;
            padding:4px 10px;
            border-radius:20px;
            font-weight:bold;
        }

        .high{
            color:#991b1b;
            background:#fee2e2;
            padding:4px 10px;
            border-radius:20px;
            font-weight:bold;
        }

        .no-data{
            text-align:center;
            padding:25px;
            color:#64748b;
        }

        .back{
            text-align:center;
            margin-top:25px;
        }

        .back a{
            text-decoration:none;
            color:#2563eb;
            font-weight:bold;
            font-size:14px;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Employee Performance Report</h2>
    <div class="subtitle">View calculated performance scores</div>

<%
    int total = 0;
    int low = 0;
    int medium = 0;
    int high = 0;
    int scoreSum = 0;

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/employee_performance_analyzer",
            "root",
            "2005"
        );

        String statSql =
            "SELECT COUNT(*) total," +
            "SUM(CASE WHEN risk_level='Low Risk' THEN 1 ELSE 0 END) lowRisk," +
            "SUM(CASE WHEN risk_level='Medium Risk' THEN 1 ELSE 0 END) midRisk," +
            "SUM(CASE WHEN risk_level='High Risk' THEN 1 ELSE 0 END) highRisk," +
            "SUM(score) scoreSum FROM performance";

        Statement st = con.createStatement();
        ResultSet rsStat = st.executeQuery(statSql);

        if(rsStat.next()){
            total = rsStat.getInt("total");
            low = rsStat.getInt("lowRisk");
            medium = rsStat.getInt("midRisk");
            high = rsStat.getInt("highRisk");
            scoreSum = rsStat.getInt("scoreSum");
        }

        int avgScore = total > 0 ? scoreSum / total : 0;
%>

    <div class="stats">
        <div class="stat-box">
            <div class="stat-value"><%= total %></div>
            <div class="stat-label">Total Records</div>
        </div>
        <div class="stat-box">
            <div class="stat-value"><%= low %></div>
            <div class="stat-label">Low Risk</div>
        </div>
        <div class="stat-box">
            <div class="stat-value"><%= medium %></div>
            <div class="stat-label">Medium Risk</div>
        </div>
        <div class="stat-box">
            <div class="stat-value"><%= avgScore %></div>
            <div class="stat-label">Average Score</div>
        </div>
    </div>

    <table>
        <tr>
            <th>Performance ID</th>
            <th>Employee ID</th>
            <th>Score</th>
            <th>Risk Level</th>
        </tr>

<%
        String sql = "SELECT * FROM performance ORDER BY score DESC";
        ResultSet rs = st.executeQuery(sql);

        boolean hasData = false;

        while(rs.next()){
            hasData = true;
            int score = rs.getInt("score");
            String risk = rs.getString("risk_level");
            String cls = risk.startsWith("Low") ? "low" :
                         risk.startsWith("Medium") ? "medium" : "high";
%>
        <tr>
            <td><%= rs.getInt("performance_id") %></td>
            <td><%= rs.getInt("emp_id") %></td>
            <td><%= score %></td>
            <td><span class="<%= cls %>"><%= risk %></span></td>
        </tr>
<%
        }

        if(!hasData){
%>
        <tr>
            <td colspan="4" class="no-data">No performance records found</td>
        </tr>
<%
        }

        con.close();
    }catch(Exception e){
        out.println("<div class='no-data'>Error : "+e.getMessage()+"</div>");
    }
%>
    </table>

    <div class="back">
        <a href="home.jsp">← Back to Dashboard</a>
    </div>
</div>

</body>
</html>
