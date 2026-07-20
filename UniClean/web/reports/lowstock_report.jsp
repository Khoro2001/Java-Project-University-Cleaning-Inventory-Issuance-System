<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Low Stock Report</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f5f5f5;
        }
        .container {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            max-width: 1000px;
            margin: 0 auto;
        }
        h1 {
            color: #333;
            border-bottom: 2px solid #ff6b6b;
            padding-bottom: 10px;
        }
        .alert-header {
            background-color: #fff3cd;
            border-left: 4px solid #ffc107;
            padding: 15px;
            margin: 20px 0;
            border-radius: 4px;
        }
        .alert-header p {
            margin: 0;
            color: #856404;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }
        th {
            background-color: #ff6b6b;
            color: white;
            font-weight: bold;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f0f0f0;
        }
        .alert-critical {
            background-color: #f8d7da;
            color: #721c24;
            padding: 5px 10px;
            border-radius: 3px;
            font-weight: bold;
        }
        .alert-high {
            background-color: #fff3cd;
            color: #856404;
            padding: 5px 10px;
            border-radius: 3px;
            font-weight: bold;
        }
        .alert-low {
            background-color: #d1ecf1;
            color: #0c5460;
            padding: 5px 10px;
            border-radius: 3px;
            font-weight: bold;
        }
        .no-data {
            text-align: center;
            padding: 30px;
            color: #666;
            font-size: 16px;
            background-color: #d4edda;
            border-radius: 4px;
        }
        .back-link {
            margin-top: 20px;
        }
        .back-link a {
            color: #ff6b6b;
            text-decoration: none;
            font-size: 14px;
        }
        .back-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>⚠️ Low Stock Alert Report</h1>
        <p>Materials below their reorder levels - Action Required!</p>
        
        <div class="alert-header">
            <p>📌 This report shows all materials with stock quantities below their reorder thresholds. Please arrange for timely restocking to avoid service disruption.</p>
        </div>

        <c:choose>
            <c:when test="${not empty lowStockItems}">
                <p><strong>Total Low Stock Items: ${lowStockItems.size()}</strong></p>
                <table>
                    <thead>
                        <tr>
                            <th>Material ID</th>
                            <th>Material Name</th>
                            <th>Current Stock</th>
                            <th>Reorder Level</th>
                            <th>Quantity Needed</th>
                            <th>Unit</th>
                            <th>Alert Level</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${lowStockItems}">
                            <tr>
                                <td>${item.materialID}</td>
                                <td>${item.materialName}</td>
                                <td>${item.currentStock}</td>
                                <td>${item.reorderLevel}</td>
                                <td><strong>${item.quantityNeeded}</strong></td>
                                <td>${item.unit}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${item.alertLevel == 'CRITICAL'}">
                                            <span class="alert-critical">🔴 CRITICAL</span>
                                        </c:when>
                                        <c:when test="${item.alertLevel == 'HIGH'}">
                                            <span class="alert-high">🟠 HIGH</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="alert-low">🟡 LOW</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    <p>✓ Good news! All materials have sufficient stock levels.</p>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="back-link">
            <a href="${pageContext.request.contextPath}/index.html">← Back to Dashboard</a>
        </div>
    </div>
</body>
</html>
