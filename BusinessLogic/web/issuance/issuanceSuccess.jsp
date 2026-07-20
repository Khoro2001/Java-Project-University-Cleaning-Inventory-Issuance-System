<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Issuance Success</title>
    <style>
        body { font-family: Arial, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { background-color: white; padding: 40px; border-radius: 8px; text-align: center; max-width: 500px; }
        .icon { font-size: 60px; margin-bottom: 20px; }
        h1 { color: #28a745; }
        .message { color: #666; margin: 20px 0; }
        .btn { padding: 10px 20px; margin: 10px; border: none; border-radius: 4px; cursor: pointer; text-decoration: none; display: inline-block; }
        .btn-primary { background-color: #28a745; color: white; }
        .btn-secondary { background-color: #6c757d; color: white; }
    </style>
</head>
<body>
    <div class="container">
        <div class="icon">✓</div>
        <h1>Material Issued Successfully!</h1>
        <div class="message">
            <p>${successMessage}</p>
            <p style="color: #28a745; font-weight: bold;">Stock has been automatically deducted from inventory.</p>
        </div>
        <a href="/BusinessLogic/web/issuance/add.jsp" class="btn btn-primary">Issue Another Material</a>
        <a href="/IssuanceReportServlet?type=history" class="btn btn-secondary">View History</a>
    </div>
</body>
</html>
