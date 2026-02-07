<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Mark Attendance</title>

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
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #64748b;
            margin-bottom: 25px;
            font-size: 14px;
        }

        .container {
            max-width: 500px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            font-size: 14px;
        }

        input, select {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 18px;
            border: 1px solid #cbd5e1;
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
            background: #10b981;
            color: white;
            border: none;
            padding: 12px;
            font-size: 15px;
            font-weight: bold;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover {
            background: #059669;
        }

        .success {
            background: #ecfdf5;
            color: #047857;
            border: 1px solid #a7f3d0;
            padding: 12px;
            border-radius: 6px;
            margin-top: 15px;
            text-align: center;
            font-weight: bold;
        }

        .error {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
            padding: 12px;
            border-radius: 6px;
            margin-top: 15px;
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

    <script>
        window.onload = function () {
            const dateInput = document.getElementById("att_date");
            if (dateInput) {
                dateInput.value = new Date().toISOString().split("T")[0];
            }
        };
    </script>
</head>
<body>

<h2>Mark Attendance</h2>
<div class="subtitle">Record employee attendance</div>

<div class="container">
    <form method="post">
        <label>Employee ID</label>
        <input type="number" name="emp_id" placeholder="Enter employee ID" required>

        <label>Attendance Date</label>
        <input type="date" name="att_date" id="att_date" required>

        <label>Status</label>
        <select name="status" required>
            <option value="Present">Present</option>
            <option value="Absent">Absent</option>
        </select>

        <button type="submit">Mark Attendance</button>
    </form>

    <%
        String empId = request.getParameter("emp_id");
        String date  = request.getParameter("att_date");
        String status = request.getParameter("status");

        if (empId != null && date != null && status != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/employee_performance_analyzer",
                    "root",
                    "2005"
                );

                // Check employee
                String checkSql = "SELECT * FROM employee WHERE emp_id=?";
                PreparedStatement cps = con.prepareStatement(checkSql);
                cps.setInt(1, Integer.parseInt(empId));
                ResultSet rs = cps.executeQuery();

                if (!rs.next()) {
                    out.println("<div class='error'>Employee ID not found</div>");
                } else {
                    // Check attendance already marked
                    String checkAtt = "SELECT * FROM attendance WHERE emp_id=? AND attendance_date=?";
                    PreparedStatement aps = con.prepareStatement(checkAtt);
                    aps.setInt(1, Integer.parseInt(empId));
                    aps.setDate(2, Date.valueOf(date));
                    ResultSet ars = aps.executeQuery();

                    if (ars.next()) {
                        out.println("<div class='error'>Attendance already marked for this date</div>");
                    } else {
                        String sql = "INSERT INTO attendance(emp_id, attendance_date, status) VALUES (?,?,?)";
                        PreparedStatement ps = con.prepareStatement(sql);
                        ps.setInt(1, Integer.parseInt(empId));
                        ps.setDate(2, Date.valueOf(date));
                        ps.setString(3, status);

                        int i = ps.executeUpdate();
                        if (i > 0) {
                            out.println("<div class='success'>Attendance marked successfully</div>");
                        }
                    }
                }

                con.close();

            } catch (Exception e) {
                out.println("<div class='error'>Error : " + e.getMessage() + "</div>");
            }
        }
    %>
</div>

<div class="back">
    <a href="home.jsp">← Back to Dashboard</a>
</div>

</body>
</html>
