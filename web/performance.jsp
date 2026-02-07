<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<!DOCTYPE html>
<html>
<head>
    <title>Performance Calculation</title>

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
            display:flex;
            align-items:center;
            justify-content:center;
            padding:20px;
        }

        .container{
            width:100%;
            max-width:700px;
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

        .info-box{
            background:#eff6ff;
            border-left:4px solid #2563eb;
            padding:12px;
            font-size:14px;
            color:#1e3a8a;
            border-radius:5px;
            margin-bottom:20px;
        }

        .form-group{
            margin-bottom:15px;
        }

        label{
            display:block;
            font-weight:bold;
            margin-bottom:6px;
            font-size:14px;
        }

        input[type="number"]{
            width:100%;
            padding:10px;
            font-size:14px;
            border-radius:5px;
            border:1px solid #cbd5e1;
        }

        input:focus{
            outline:none;
            border-color:#2563eb;
        }

        button{
            width:100%;
            padding:12px;
            background:#16a34a;
            color:white;
            font-size:15px;
            font-weight:bold;
            border:none;
            border-radius:6px;
            cursor:pointer;
            margin-top:10px;
        }

        button:hover{
            background:#15803d;
        }

        .result-box{
            margin-top:25px;
            padding:20px;
            background:#f8fafc;
            border-radius:8px;
            border:1px solid #e2e8f0;
        }

        .row{
            display:flex;
            justify-content:space-between;
            padding:8px 0;
            font-size:14px;
        }

        .row strong{
            color:#1e293b;
        }

        .total{
            margin-top:10px;
            padding:12px;
            background:#eff6ff;
            border-left:4px solid #2563eb;
            font-weight:bold;
            font-size:15px;
        }

        .risk{
            margin-top:10px;
            padding:12px;
            text-align:center;
            font-weight:bold;
            border-radius:6px;
        }

        .low{ background:#dcfce7; color:#166534; }
        .medium{ background:#fef9c3; color:#854d0e; }
        .high{ background:#fee2e2; color:#991b1b; }

        .error{
            margin-top:15px;
            padding:10px;
            background:#fee2e2;
            color:#991b1b;
            border-radius:5px;
            text-align:center;
            font-size:14px;
        }

        .back{
            text-align:center;
            margin-top:20px;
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
    <h2>Employee Performance</h2>
    <div class="subtitle">Calculate performance score</div>

    <div class="info-box">
        ✔ Attendance : +10 per present day<br>
        ✔ Task : +10 completed / -5 delayed<br>
        ✔ Project : +20 completed / -10 delayed
    </div>

    <form method="post">
        <div class="form-group">
            <label>Employee ID</label>
            <input type="number" name="emp_id" min="1" required placeholder="Enter Employee ID">
        </div>
        <button type="submit">Calculate Performance</button>
    </form>

<%
    String empId = request.getParameter("emp_id");

    if(empId != null){
        int attendanceScore = 0;
        int taskScore = 0;
        int projectScore = 0;
        int totalScore = 0;
        String riskLevel = "";

        String month = new SimpleDateFormat("MMMM-yyyy").format(new Date());

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                "root",
                "2005"
            );

            // Attendance
            PreparedStatement ps1 =
                con.prepareStatement("SELECT COUNT(*) FROM attendance WHERE emp_id=? AND status='Present'");
            ps1.setInt(1, Integer.parseInt(empId));
            ResultSet rs1 = ps1.executeQuery();
            if(rs1.next()){
                attendanceScore = rs1.getInt(1) * 10;
            }

            // Task
            PreparedStatement ps2 =
                con.prepareStatement("SELECT status FROM task WHERE emp_id=?");
            ps2.setInt(1, Integer.parseInt(empId));
            ResultSet rs2 = ps2.executeQuery();
            while(rs2.next()){
                if("Completed".equals(rs2.getString("status")))
                    taskScore += 10;
                else if("Delayed".equals(rs2.getString("status")))
                    taskScore -= 5;
            }

            // Project
            PreparedStatement ps3 =
                con.prepareStatement("SELECT status FROM project WHERE emp_id=?");
            ps3.setInt(1, Integer.parseInt(empId));
            ResultSet rs3 = ps3.executeQuery();
            while(rs3.next()){
                if("Completed".equals(rs3.getString("status")))
                    projectScore += 20;
                else if("Delayed".equals(rs3.getString("status")))
                    projectScore -= 10;
            }

            totalScore = attendanceScore + taskScore + projectScore;

            if(totalScore >= 100)
                riskLevel = "Low Risk";
            else if(totalScore >= 60)
                riskLevel = "Medium Risk";
            else
                riskLevel = "High Risk";

            PreparedStatement ps4 =
                con.prepareStatement(
                    "INSERT INTO performance(emp_id, month, score, risk_level) VALUES (?,?,?,?)");
            ps4.setInt(1, Integer.parseInt(empId));
            ps4.setString(2, month);
            ps4.setInt(3, totalScore);
            ps4.setString(4, riskLevel);
            ps4.executeUpdate();
%>

    <div class="result-box">
        <div class="row"><span>Attendance Score</span><strong><%=attendanceScore%></strong></div>
        <div class="row"><span>Task Score</span><strong><%=taskScore%></strong></div>
        <div class="row"><span>Project Score</span><strong><%=projectScore%></strong></div>

        <div class="total">Total Score : <%=totalScore%></div>

        <div class="risk <%= riskLevel.startsWith("Low") ? "low" :
                            riskLevel.startsWith("Medium") ? "medium" : "high" %>">
            Risk Level : <%=riskLevel%>
        </div>
    </div>

<%
            con.close();
        }catch(Exception e){
            out.println("<div class='error'>Error : "+e.getMessage()+"</div>");
        }
    }
%>

    <div class="back">
        <a href="home.jsp">← Back to Dashboard</a>
    </div>
</div>

</body>
</html>
