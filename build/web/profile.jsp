<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>User Profile</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
        }

        body {
            background: #f4f6fb;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1e293b;
        }

        .container {
            width: 100%;
            max-width: 600px;
            padding: 20px;
        }

        h2 {
            text-align: center;
            margin-bottom: 10px;
            color: #2563eb;
        }

        .profile-header {
            text-align: center;
            color: #64748b;
            margin-bottom: 25px;
        }

        .profile-card {
            background: #ffffff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }

        .avatar {
            width: 90px;
            height: 90px;
            border-radius: 50%;
            background: #2563eb;
            color: #ffffff;
            font-size: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
        }

        .info-note {
            text-align: center;
            background: #eef2ff;
            color: #475569;
            padding: 10px;
            border-left: 4px solid #2563eb;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .info-list {
            margin-top: 10px;
        }

        .info-item {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #e2e8f0;
        }

        .info-item:last-child {
            border-bottom: none;
        }

        .info-label {
            color: #64748b;
            font-size: 14px;
            text-transform: uppercase;
        }

        .info-value {
            font-weight: 600;
            color: #1e293b;
        }

        .back-link {
            text-align: center;
            margin-top: 25px;
        }

        .back-link a {
            text-decoration: none;
            color: #ffffff;
            background: #2563eb;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: 600;
            display: inline-block;
        }

        .back-link a:hover {
            background: #1d4ed8;
        }

        @media (max-width: 480px) {
            .profile-card {
                padding: 20px;
            }

            .info-item {
                flex-direction: column;
                gap: 4px;
            }
        }
    </style>
</head>
<body>

<div class="container">

    <h2>User Profile</h2>
    <div class="profile-header">
        View your account information
    </div>

    <div class="profile-card">

        <div class="avatar">👤</div>

        <div class="info-note">
            Welcome to Employee Performance Analyzer System
        </div>

        <div class="info-list">
            <div class="info-item">
                <div class="info-label">Project</div>
                <div class="info-value">Employee Performance Analyzer</div>
            </div>

            <div class="info-item">
                <div class="info-label">Role</div>
                <div class="info-value">Admin / Manager</div>
            </div>

            <div class="info-item">
                <div class="info-label">Technology</div>
                <div class="info-value">JSP, JDBC, MySQL</div>
            </div>
        </div>

        <div class="back-link">
            <a href="home.jsp">← Back to Home</a>
        </div>

    </div>
</div>

</body>
</html>
