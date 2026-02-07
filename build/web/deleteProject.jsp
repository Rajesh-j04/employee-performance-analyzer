<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Delete Project</title>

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
            color: #dc2626;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            font-size: 14px;
            color: #64748b;
            margin-bottom: 20px;
        }

        .warning-box {
            background: #fff7ed;
            border-left: 4px solid #f59e0b;
            padding: 12px;
            font-size: 14px;
            color: #7c2d12;
            border-radius: 5px;
            margin-bottom: 20px;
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

        input[type="number"] {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            border-radius: 5px;
            border: 1px solid #cbd5e1;
        }

        input:focus {
            outline: none;
            border-color: #dc2626;
        }

        .confirm-box {
            margin-top: 10px;
            font-size: 13px;
            color: #991b1b;
            display: none;
        }

        .confirm-box input {
            margin-right: 6px;
        }

        button {
            width: 100%;
            padding: 11px;
            background: #dc2626;
            color: white;
            font-size: 15px;
            font-weight: bold;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 15px;
        }

        button:disabled {
            background: #fca5a5;
            cursor: not-allowed;
        }

        button:hover:enabled {
            background: #b91c1c;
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
    <h2>Delete Project</h2>
    <div class="subtitle">Remove project permanently</div>

    <div class="warning-box">
        ⚠️ This action is permanent and cannot be undone.
    </div>

    <form method="post" id="deleteForm">
        <div class="form-group">
            <label>Project ID</label>
            <input type="number" name="project_id" id="project_id"
                   placeholder="Enter Project ID" min="1">
        </div>

        <div class="confirm-box" id="confirmBox">
            <label>
                <input type="checkbox" id="confirmDelete">
                I confirm delete this project
            </label>
        </div>

        <button type="submit" id="deleteBtn" disabled>Delete Project</button>
    </form>

<%
    String projectId = request.getParameter("project_id");

    if (projectId != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                "root",
                "2005"
            );

            String sql = "DELETE FROM project WHERE project_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(projectId));

            int rows = ps.executeUpdate();

            if (rows > 0) {
                out.println("<div class='success-message'>Project Deleted Successfully</div>");
            } else {
                out.println("<div class='error-message'>Project ID not found</div>");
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
    const projectIdInput = document.getElementById('project_id');
    const confirmBox = document.getElementById('confirmBox');
    const confirmCheck = document.getElementById('confirmDelete');
    const deleteBtn = document.getElementById('deleteBtn');

    projectIdInput.addEventListener('input', () => {
        if (projectIdInput.value.trim() !== '') {
            confirmBox.style.display = 'block';
            deleteBtn.disabled = true;
            confirmCheck.checked = false;
        } else {
            confirmBox.style.display = 'none';
            deleteBtn.disabled = true;
        }
    });

    confirmCheck.addEventListener('change', () => {
        deleteBtn.disabled = !confirmCheck.checked;
    });
</script>

</body>
</html>
