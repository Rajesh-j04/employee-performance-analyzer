<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Assign Project</title>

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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            background: #ffffff;
            width: 100%;
            max-width: 550px;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #2563eb;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            font-size: 14px;
            color: #64748b;
            margin-bottom: 20px;
        }

        .info {
            background: #eff6ff;
            color: #1e40af;
            font-size: 13px;
            padding: 8px 12px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 6px;
            font-size: 14px;
        }

        input, select {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            border-radius: 6px;
            border: 1px solid #cbd5e1;
        }

        input:focus, select:focus {
            outline: none;
            border-color: #2563eb;
        }

        button {
            width: 100%;
            padding: 11px;
            background: #2563eb;
            color: white;
            font-size: 15px;
            font-weight: bold;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 10px;
        }

        button:hover {
            background: #1d4ed8;
        }

        .success-message {
            background: #dcfce7;
            color: #166534;
            padding: 10px;
            margin-top: 15px;
            border-radius: 6px;
            text-align: center;
            font-size: 14px;
        }

        .error-message {
            background: #fee2e2;
            color: #991b1b;
            padding: 10px;
            margin-top: 15px;
            border-radius: 6px;
            text-align: center;
            font-size: 14px;
        }

        .back {
            text-align: center;
            margin-top: 20px;
        }

        .back a {
            text-decoration: none;
            color: #2563eb;
            font-weight: bold;
            font-size: 14px;
        }

        .back a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Assign Project</h2>
    <div class="subtitle">Assign project with timeline and status</div>

    <div class="info">Start date is set to today by default</div>

    <form method="post" id="projectForm">
        <div class="form-group">
            <label>Employee ID</label>
            <input type="number" name="emp_id" id="emp_id" min="1" required>
        </div>

        <div class="form-group">
            <label>Project Name</label>
            <input type="text" name="project_name" id="project_name" required>
        </div>

        <div class="form-group">
            <label>Start Date</label>
            <input type="date" name="start_date" id="start_date" required>
        </div>

        <div class="form-group">
            <label>End Date</label>
            <input type="date" name="end_date" id="end_date" required>
        </div>

        <div class="form-group">
            <label>Status</label>
            <select name="status" id="status" required>
                <option value="Started">Started</option>
                <option value="In Progress">In Progress</option>
                <option value="Completed">Completed</option>
                <option value="Delayed">Delayed</option>
            </select>
        </div>

        <button type="submit">Assign Project</button>
    </form>

<%
    String empId = request.getParameter("emp_id");
    String pname = request.getParameter("project_name");
    String start = request.getParameter("start_date");
    String end = request.getParameter("end_date");
    String status = request.getParameter("status");

    if (empId != null && pname != null && start != null && end != null && status != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                "root",
                "2005"
            );

            String sql =
              "INSERT INTO project(emp_id, project_name, start_date, end_date, status) VALUES (?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(empId));
            ps.setString(2, pname);
            ps.setDate(3, Date.valueOf(start));
            ps.setDate(4, Date.valueOf(end));
            ps.setString(5, status);

            int i = ps.executeUpdate();

            if (i > 0) {
                out.println("<div class='success-message'>Project Assigned Successfully</div>");
            }

            con.close();

        } catch (Exception e) {
            out.println("<div class='error-message'>Error : " + e.getMessage() + "</div>");
        }
    }
%>

    <div class="back">
        <a href="home.jsp">← Back to Dashboard</a>
    </div>
</div>

<script>
    const today = new Date().toISOString().split('T')[0];
    document.getElementById('start_date').value = today;
    document.getElementById('start_date').min = today;
    document.getElementById('end_date').min = today;
</script>

</body>
</html>
