<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Home - Employee Performance Analyzer</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
        }

        body {
            background: #f4f6fb;
            color: #1e293b;
            min-height: 100vh;
        }

        /* Top bar */
        .topbar {
            background: #2563eb;
            color: #fff;
            padding: 16px 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .topbar h3 {
            font-size: 20px;
            font-weight: 600;
        }

        .menu-icon {
            font-size: 24px;
            cursor: pointer;
        }

        /* Overlay */
        .overlay {
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.4);
            display: none;
        }

        /* Sidebar */
        .side-menu {
            position: fixed;
            top: 0;
            right: 0;
            width: 0;
            height: 100%;
            background: #1e293b;
            overflow: hidden;
            transition: 0.3s;
            display: flex;
            flex-direction: column;
        }

        .close-btn {
            color: #fff;
            font-size: 28px;
            padding: 16px;
            text-align: right;
            cursor: pointer;
            border-bottom: 1px solid #334155;
        }

        .side-menu a {
            padding: 14px 20px;
            color: #e5e7eb;
            text-decoration: none;
            border-bottom: 1px solid #334155;
            font-size: 15px;
        }

        .side-menu a:hover {
            background: #334155;
            color: #fff;
        }

        .logout {
            margin-top: auto;
            padding: 20px;
        }

        .logout a {
            display: block;
            text-align: center;
            padding: 12px;
            background: #ef4444;
            color: #fff;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
        }

        .logout a:hover {
            background: #dc2626;
        }

        /* Content */
        .content {
            padding: 30px;
            max-width: 1200px;
            margin: auto;
        }

        .welcome-badge {
            display: inline-block;
            background: #2563eb;
            color: #fff;
            padding: 10px 20px;
            border-radius: 20px;
            margin-bottom: 20px;
            font-weight: 600;
        }

        h2 {
            font-size: 26px;
            margin-bottom: 10px;
        }

        .content p {
            color: #475569;
            margin-bottom: 30px;
        }

        h3 {
            margin: 25px 0 15px;
            border-bottom: 2px solid #e2e8f0;
            padding-bottom: 8px;
            font-size: 18px;
        }

        .content a {
            display: inline-block;
            margin: 6px 10px 6px 0;
            padding: 12px 18px;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 6px;
            text-decoration: none;
            color: #1e293b;
            font-size: 14px;
        }

        .content a:hover {
            background: #2563eb;
            color: #fff;
            border-color: #2563eb;
        }

        hr {
            margin: 30px 0;
            border: none;
            border-top: 1px solid #e2e8f0;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .content a {
                display: block;
                width: 100%;
            }
        }
    </style>

    <script>
        function openMenu() {
            document.getElementById("sideMenu").style.width = "260px";
            document.getElementById("overlay").style.display = "block";
            document.body.style.overflow = "hidden";
        }

        function closeMenu() {
            document.getElementById("sideMenu").style.width = "0";
            document.getElementById("overlay").style.display = "none";
            document.body.style.overflow = "auto";
        }
    </script>
</head>
<body>

<!-- TOP BAR -->
<div class="topbar">
    <h3>Employee Performance Analyzer</h3>
    <span class="menu-icon" onclick="openMenu()">☰</span>
</div>

<!-- OVERLAY -->
<div id="overlay" class="overlay" onclick="closeMenu()"></div>

<!-- SIDEBAR -->
<div id="sideMenu" class="side-menu">
    <div class="close-btn" onclick="closeMenu()">×</div>

    <a href="profile.jsp">Profile</a>
    <a href="about.jsp">About Application</a>

    <div class="logout">
        <a href="login.jsp">Logout</a>
    </div>
</div>

<!-- MAIN CONTENT -->
<div class="content">

    <div class="welcome-badge">Welcome! Choose an option below</div>

    <h2>Employee Performance Analyzer</h2>
    <p>Manage employee performance, attendance, tasks, and projects efficiently.</p>

    <hr>

    <h3>Employee Management</h3>
    <a href="addEmployee.jsp">Add Employee</a>
    <a href="viewEmployee.jsp">View Employees</a>
    <a href="updateEmployee.jsp">Update Employee</a>
    <a href="deleteEmployee.jsp">Delete Employee</a>

    <hr>

    <h3>Attendance Management</h3>
    <a href="attendance.jsp">Mark Attendance</a>
    <a href="viewAttendance.jsp">View Attendance</a>

    <hr>

    <h3>Task Management</h3>
    <a href="task.jsp">Assign Task</a>
    <a href="viewTask.jsp">View Tasks</a>
    <a href="updateTask.jsp">Update Task</a>
    <a href="deleteTask.jsp">Delete Task</a>

    <hr>

    <h3>Project Management</h3>
    <a href="project.jsp">Assign Project</a>
    <a href="viewProject.jsp">View Projects</a>
    <a href="updateProject.jsp">Update Project</a>
    <a href="deleteProject.jsp">Delete Project</a>

    <hr>

    <h3>Performance</h3>
    <a href="performance.jsp">Calculate Performance</a>
    <a href="viewPerformance.jsp">View Performance Report</a>

</div>

</body>
</html>
