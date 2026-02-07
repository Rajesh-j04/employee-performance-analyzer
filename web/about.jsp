<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>About</title>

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
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #1e293b;
            margin-bottom: 10px;
        }

        .about-header {
            text-align: center;
            color: #64748b;
            margin-bottom: 25px;
            font-size: 15px;
        }

        .about-card {
            background: #ffffff;
            max-width: 600px;
            width: 100%;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .system-logo {
            text-align: center;
            margin-bottom: 20px;
        }

        .system-logo::before {
            content: "📊";
            display: block;
            font-size: 36px;
            margin-bottom: 8px;
        }

        .system-logo span {
            font-size: 18px;
            font-weight: bold;
            color: #2563eb;
        }

        .info-item {
            display: flex;
            gap: 15px;
            padding: 15px 0;
            border-bottom: 1px solid #e5e7eb;
        }

        .info-item:last-child {
            border-bottom: none;
        }

        .info-item::before {
            font-size: 20px;
        }

        .info-item:nth-child(1)::before { content: "📋"; }
        .info-item:nth-child(2)::before { content: "🚀"; }
        .info-item:nth-child(3)::before { content: "🎯"; }
        .info-item:nth-child(4)::before { content: "🔒"; }

        .info-label {
            font-size: 12px;
            text-transform: uppercase;
            color: #64748b;
            font-weight: bold;
            margin-bottom: 4px;
        }

        .info-value {
            font-size: 15px;
            color: #1e293b;
        }

        .footer {
            text-align: center;
            font-size: 13px;
            color: #64748b;
            margin-top: 20px;
            border-top: 1px solid #e5e7eb;
            padding-top: 15px;
        }

        .back-link {
            text-align: center;
            margin-top: 20px;
        }

        .back-link a {
            text-decoration: none;
            color: #2563eb;
            border: 1px solid #2563eb;
            padding: 8px 16px;
            border-radius: 5px;
            font-size: 14px;
            display: inline-block;
            transition: background 0.3s;
        }

        .back-link a:hover {
            background: #2563eb;
            color: white;
        }

        @media (max-width: 480px) {
            .about-card {
                padding: 20px;
            }

            .info-item {
                flex-direction: column;
                text-align: center;
            }
        }
    </style>
</head>

<body>
    <div class="content-wrapper">
        <h2>About Application</h2>
        <div class="about-header">
            Learn more about the Employee Performance Analyzer system
        </div>

        <div class="about-card">

            <div class="system-logo">
                <span>Employee Performance Analyzer</span>
            </div>

            <div class="info-item">
                <div>
                    <div class="info-label">Application Name</div>
                    <div class="info-value">Employee Performance Analyzer</div>
                </div>
            </div>

            <div class="info-item">
                <div>
                    <div class="info-label">Version</div>
                    <div class="info-value">v1.0</div>
                </div>
            </div>

            <div class="info-item">
                <div>
                    <div class="info-label">Purpose</div>
                    <div class="info-value">Company Use</div>
                </div>
            </div>

            <div class="info-item">
                <div>
                    <div class="info-label">Access</div>
                    <div class="info-value">Restricted to Authorized Users Only</div>
                </div>
            </div>

            <div class="footer">
                © 2025 Employee Performance Analyzer. All rights reserved.
            </div>

            <div class="back-link">
                <a href="home.jsp">← Back to Home</a>
            </div>
        </div>
    </div>
</body>
</html>
