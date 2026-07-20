<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .error-container {
            background-color: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            text-align: center;
            max-width: 600px;
        }
        .error-icon {
            font-size: 60px;
            margin-bottom: 20px;
            animation: shake 0.5s ease-in-out;
        }
        @keyframes shake {
            0%, 100% {
                transform: translateX(0);
            }
            25% {
                transform: translateX(-10px);
            }
            75% {
                transform: translateX(10px);
            }
        }
        h1 {
            color: #dc3545;
            margin: 0 0 15px 0;
        }
        .error-message {
            color: #333;
            margin: 15px 0;
            font-size: 16px;
        }
        .error-details {
            background-color: #f8d7da;
            border: 1px solid #f5c6cb;
            border-radius: 4px;
            padding: 15px;
            margin: 20px 0;
            text-align: left;
            color: #721c24;
        }
        .error-details h3 {
            margin-top: 0;
            color: #721c24;
        }
        .error-details p {
            margin: 10px 0;
        }
        .action-buttons {
            margin-top: 30px;
            display: flex;
            gap: 10px;
            justify-content: center;
            flex-wrap: wrap;
        }
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
            transition: all 0.3s ease;
            display: inline-block;
        }
        .btn-primary {
            background-color: #007bff;
            color: white;
        }
        .btn-primary:hover {
            background-color: #0056b3;
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
        }
        .btn-back {
            background-color: #dc3545;
            color: white;
        }
        .btn-back:hover {
            background-color: #c82333;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon">⚠️</div>
        <h1>Error Processing Your Request</h1>
        
        <div class="error-message">
            <p>An error occurred while processing your request. Please review the details below.</p>
        </div>
        
        <div class="error-details">
            <h3>Error Details:</h3>
            <p>
                <strong>
                    <%= request.getAttribute("errorMessage") != null ? 
                        request.getAttribute("errorMessage") : 
                        "An unexpected error occurred. Please try again." %>
                </strong>
            </p>
        </div>
        
        <div class="action-buttons">
            <a href="javascript:history.back();" class="btn btn-back">
                ← Go Back
            </a>
            <a href="${pageContext.request.contextPath}/index.html" class="btn btn-secondary">
                Return to Dashboard
            </a>
            <a href="${pageContext.request.contextPath}/InventoryReportServlet?type=inventory" class="btn btn-primary">
                View Inventory Report
            </a>
        </div>
    </div>
</body>
</html>
