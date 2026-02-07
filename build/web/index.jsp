<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Performance Analyzer</title>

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
            flex-direction: column;
        }

        .header {
            padding: 25px;
            text-align: center;
            background: #2563eb;
        }

        .logo {
            color: white;
            font-size: 28px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .main {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .card {
            background: white;
            border-radius: 10px;
            padding: 35px;
            max-width: 420px;
            width: 100%;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
            text-align: center;
        }

        .icon {
            font-size: 42px;
            margin-bottom: 15px;
        }

        .title {
            font-size: 22px;
            color: #1e293b;
            margin-bottom: 10px;
            font-weight: bold;
        }

        .subtitle {
            color: #64748b;
            margin-bottom: 25px;
            font-size: 15px;
            line-height: 1.5;
        }

        .login-btn {
            display: block;
            width: 100%;
            padding: 12px;
            background: #2563eb;
            color: white;
            border-radius: 6px;
            font-size: 16px;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.3s;
        }

        .login-btn:hover {
            background: #1d4ed8;
        }

        .footer {
            padding: 20px;
            text-align: center;
            color: #64748b;
            font-size: 13px;
            background: #f1f5f9;
        }

        @media (max-width: 480px) {
            .card {
                padding: 25px;
            }

            .logo {
                font-size: 24px;
            }
        }
    </style>
</head>

<body>
    <header class="header">
        <div class="logo">
            Employee Performance Analyzer
        </div>
    </header>

    <main class="main">
        <div class="card">
            <div class="icon">📊</div>
            <h1 class="title">Employee Performance Analyzer</h1>
            <p class="subtitle">
                A simple and efficient system to analyze and manage employee performance.
            </p>
            <a href="login.jsp" class="login-btn">
                Login to System
            </a>
        </div>
    </main>

    <footer class="footer">
        © 2025 Employee Performance Analyzer. All rights reserved.
    </footer>
</body>
</html>
