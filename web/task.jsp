<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Assign Task</title>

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
            max-width: 600px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }

        .form-group {
            margin-bottom: 18px;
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
            border: 1px solid #cbd5f5;
            border-radius: 6px;
            font-size: 14px;
        }

        input:focus, select:focus {
            outline: none;
            border-color: #2563eb;
            background: #f8fafc;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #1d4ed8;
        }

        .success-message {
            margin-top: 20px;
            background: #ecfdf5;
            color: #047857;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
            font-weight: bold;
        }

        .error-message {
            margin-top: 20px;
            background: #fef2f2;
            color: #b91c1c;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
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

        @media (max-width: 600px) {
            body {
                padding: 15px;
            }
        }
    </style>
</head>
<body>

<h2>Assign Task</h2>
<div class="subtitle">Assign tasks to employees</div>

<div class="container">
    <form method="post">
        <div class="form-group">
            <label>Employee ID</label>
            <input type="number" name="emp_id" required min="1">
        </div>

        <div class="form-group">
            <label>Task Name</label>
            <input type="text" name="task_name" required>
        </div>

        <div class="form-group">
            <label>Deadline</label>
            <input type="date" name="deadline" required>
        </div>

        <div class="form-group">
            <label>Status</label>
            <select name="status" required>
                <option value="Assigned">Assigned</option>
                <option value="Completed">Completed</option>
                <option value="Delayed">Delayed</option>
            </select>
        </div>

        <button type="submit">Assign Task</button>
    </form>

    <%
        String empId = request.getParameter("emp_id");
        String taskName = request.getParameter("task_name");
        String deadline = request.getParameter("deadline");
        String status = request.getParameter("status");

        if (empId != null && taskName != null && deadline != null && status != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                    "root",
                    "2005"
                );

                String checkSql = "SELECT * FROM employee WHERE emp_id=?";
                PreparedStatement checkPs = con.prepareStatement(checkSql);
                checkPs.setInt(1, Integer.parseInt(empId));
                ResultSet rs = checkPs.executeQuery();

                if (!rs.next()) {
                    out.println("<div class='error-message'>Employee ID not found</div>");
                } else {
                    String sql = "INSERT INTO task(emp_id, task_name, deadline, status) VALUES (?,?,?,?)";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setInt(1, Integer.parseInt(empId));
                    ps.setString(2, taskName);
                    ps.setDate(3, Date.valueOf(deadline));
                    ps.setString(4, status);

                    int i = ps.executeUpdate();
                    if (i > 0) {
                        out.println("<div class='success-message'>Task Assigned Successfully</div>");
                    }
                }

                con.close();
            } catch (Exception e) {
                out.println("<div class='error-message'>Error : " + e.getMessage() + "</div>");
            }
        }
    %>
</div>

<div class="back">
    <a href="home.jsp">← Back to Dashboard</a>
</div>

</body>
</html>
