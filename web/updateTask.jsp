<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Task</title>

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
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            background: #ffffff;
            width: 100%;
            max-width: 500px;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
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

        .note {
            background: #eef2ff;
            border-left: 4px solid #2563eb;
            padding: 10px;
            font-size: 13px;
            color: #475569;
            margin-bottom: 20px;
            border-radius: 5px;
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
            border-radius: 5px;
            border: 1px solid #cbd5e1;
        }

        input:focus, select:focus {
            outline: none;
            border-color: #2563eb;
        }

        button {
            width: 100%;
            padding: 11px;
            background: #f59e0b;
            color: white;
            font-size: 15px;
            font-weight: bold;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 10px;
        }

        button:hover {
            background: #d97706;
        }

        .success-message {
            background: #dcfce7;
            color: #166534;
            padding: 10px;
            margin-top: 15px;
            border-radius: 5px;
            text-align: center;
            font-size: 14px;
        }

        .error-message {
            background: #fee2e2;
            color: #991b1b;
            padding: 10px;
            margin-top: 15px;
            border-radius: 5px;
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
    <h2>Update Task</h2>
    <div class="subtitle">Modify task deadline or status</div>

    <div class="note">
        Enter Task ID and update deadline and/or status.
    </div>

    <form method="post">
        <div class="form-group">
            <label>Task ID</label>
            <input type="number" name="task_id" placeholder="Enter Task ID" required>
        </div>

        <div class="form-group">
            <label>New Deadline</label>
            <input type="date" name="deadline">
        </div>

        <div class="form-group">
            <label>New Status</label>
            <select name="status" required>
                <option value="Assigned">Assigned</option>
                <option value="Completed">Completed</option>
                <option value="Delayed">Delayed</option>
            </select>
        </div>

        <button type="submit">Update Task</button>
    </form>

<%
    String taskId = request.getParameter("task_id");
    String deadline = request.getParameter("deadline");
    String status = request.getParameter("status");

    if (taskId != null && deadline != null && status != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                "root",
                "2005"
            );

            StringBuilder sqlBuilder = new StringBuilder("UPDATE task SET ");
            boolean hasFields = false;

            if (!deadline.isEmpty()) {
                sqlBuilder.append("deadline=?");
                hasFields = true;
            }

            if (hasFields) {
                sqlBuilder.append(", ");
            }

            sqlBuilder.append("status=? WHERE task_id=?");

            PreparedStatement ps = con.prepareStatement(sqlBuilder.toString());

            int index = 1;

            if (!deadline.isEmpty()) {
                ps.setDate(index++, Date.valueOf(deadline));
            }

            ps.setString(index++, status);
            ps.setInt(index, Integer.parseInt(taskId));

            int rows = ps.executeUpdate();

            if (rows > 0) {
                out.println("<div class='success-message'>Task Updated Successfully</div>");
            } else {
                out.println("<div class='error-message'>Task ID not found</div>");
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

</body>
</html>
