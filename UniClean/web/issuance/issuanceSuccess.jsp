<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Issuance Success</title>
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
        .success-container {
            background-color: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            text-align: center;
            max-width: 500px;
        }
        .success-icon {
            font-size: 60px;
            margin-bottom: 20px;
            animation: scaleIn 0.5s ease-in-out;
        }
        @keyframes scaleIn {
            from {
                transform: scale(0);
            }
            to {
                transform: scale(1);
            }
        }
        h1 {
            color: #28a745;
            margin: 0 0 15px 0;
        }
        .success-message {
            color: #333;
            margin: 15px 0;
            font-size: 16px;
        }
        .details {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 4px;
            margin: 20px 0;
            text-align: left;
        }
        .details p {
            margin: 10px 0;
            color: #666;
        }
        .details strong {
            color: #333;
        }
        .action-buttons {
            margin-top: 30px;
            display: flex;
            gap: 10px;
            justify-content: center;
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
            background-color: #28a745;
            color: white;
        }
        .btn-primary:hover {
            background-color: #218838;
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>
    <div class="success-container">
        <div class="success-icon">✓</div>
        <h1>Material Issued Successfully!</h1>
        
        <div class="success-message">
            <p>The material has been successfully issued to the cleaner.</p>
        </div>
        
        <div class="details">
            <p>
                <strong>Message:</strong> ${successMessage}
            </p>
            <p style="color: #28a745; font-weight: bold;">
                Stock has been automatically deducted from inventory.
            </p>
        </div>
        
        <div class="action-buttons">
            <a href="${pageContext.request.contextPath}/issuance/issue.jsp" class="btn btn-primary">
                Issue Another Material
            </a>
            <a href="${pageContext.request.contextPath}/IssuanceReportServlet?type=history" class="btn btn-secondary">
                View Issuance History
            </a>
        </div>
    </div>
</body>
</html>
