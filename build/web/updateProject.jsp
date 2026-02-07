<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Project</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, sans-serif;
        }

        body{
            background:#f1f5f9;
            min-height:100vh;
            padding:20px;
        }

        h2{
            text-align:center;
            color:#2563eb;
            margin-bottom:10px;
        }

        .subtitle{
            text-align:center;
            color:#64748b;
            margin-bottom:20px;
            font-size:14px;
        }

        .form-box{
            max-width:500px;
            margin:auto;
            background:#fff;
            padding:25px;
            border-radius:10px;
            box-shadow:0 10px 25px rgba(0,0,0,0.1);
        }

        .form-group{
            margin-bottom:15px;
        }

        label{
            display:block;
            margin-bottom:6px;
            font-weight:bold;
            color:#1e293b;
        }

        input, select{
            width:100%;
            padding:10px;
            border:1px solid #cbd5e1;
            border-radius:6px;
            font-size:14px;
        }

        input:focus, select:focus{
            outline:none;
            border-color:#2563eb;
        }

        button{
            width:100%;
            padding:10px;
            background:#f59e0b;
            border:none;
            border-radius:6px;
            color:#fff;
            font-size:15px;
            font-weight:bold;
            cursor:pointer;
        }

        button:hover{
            background:#d97706;
        }

        .success-message{
            max-width:500px;
            margin:15px auto;
            padding:10px;
            text-align:center;
            border-radius:6px;
            background:#ecfdf5;
            color:#10b981;
            border:1px solid #10b981;
        }

        .error-message{
            max-width:500px;
            margin:15px auto;
            padding:10px;
            text-align:center;
            border-radius:6px;
            background:#fef2f2;
            color:#ef4444;
            border:1px solid #ef4444;
        }

        .back{
            text-align:center;
            margin-top:20px;
        }

        .back a{
            text-decoration:none;
            font-weight:bold;
            color:#2563eb;
        }

        .back a:hover{
            text-decoration:underline;
        }
    </style>
</head>
<body>

<h2>Update Project</h2>
<div class="subtitle">Update project end date and status</div>

<div class="form-box">
<form method="post">

    <div class="form-group">
        <label>Project ID</label>
        <input type="number" name="project_id" required min="1">
    </div>

    <div class="form-group">
        <label>New End Date</label>
        <input type="date" name="end_date" required>
    </div>

    <div class="form-group">
        <label>Status</label>
        <select name="status" required>
            <option value="Started">Started</option>
            <option value="In Progress">In Progress</option>
            <option value="Completed">Completed</option>
            <option value="Delayed">Delayed</option>
        </select>
    </div>

    <button type="submit">Update Project</button>

</form>
</div>

<%
    String projectId = request.getParameter("project_id");
    String endDate   = request.getParameter("end_date");
    String status    = request.getParameter("status");

    if(projectId != null && endDate != null && status != null){

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                "root",
                "2005"
            );

            String sql = "UPDATE project SET end_date=?, status=? WHERE project_id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setDate(1, Date.valueOf(endDate));
            ps.setString(2, status);
            ps.setInt(3, Integer.parseInt(projectId));

            int rows = ps.executeUpdate();

            if(rows > 0){
                out.println("<div class='success-message'>Project Updated Successfully</div>");
            }else{
                out.println("<div class='error-message'>Project ID Not Found</div>");
            }

            con.close();

        }catch(Exception e){
            out.println("<div class='error-message'>Error : "+e.getMessage()+"</div>");
        }
    }
%>

<div class="back">
    <a href="home.jsp">← Back to Dashboard</a>
</div>

</body>
</html>
