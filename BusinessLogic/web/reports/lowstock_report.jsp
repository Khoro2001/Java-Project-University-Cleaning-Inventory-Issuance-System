<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Low Stock Report</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background-color: #f5f5f5; }
        .container { background-color: white; padding: 20px; border-radius: 8px; max-width: 1000px; margin: 0 auto; }
        h1 { color: #333; border-bottom: 2px solid #ff6b6b; padding-bottom: 10px; }
        table { width: 100%; border-collapse: collapse; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #ff6b6b; color: white; }
        .alert-critical { background-color: #f8d7da; padding: 5px; border-radius: 3px; }
        .alert-high { background-color: #fff3cd; padding: 5px; border-radius: 3px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>⚠️ Low Stock Alert Report</h1>
        
        <c:if test="${not empty lowStockItems}">
            <table>
                <tr>
                    <th>Material Name</th>
                    <th>Current Stock</th>
                    <th>Reorder Level</th>
                    <th>Quantity Needed</th>
                    <th>Alert Level</th>
                </tr>
                <c:forEach var="item" items="${lowStockItems}">
                    <tr>
                        <td>${item.materialName}</td>
                        <td>${item.currentStock}</td>
                        <td>${item.reorderLevel}</td>
                        <td>${item.quantityNeeded}</td>
                        <td>
                            <c:if test="${item.alertLevel == 'CRITICAL'}">
                                <span class="alert-critical">CRITICAL</span>
                            </c:if>
                            <c:if test="${item.alertLevel == 'HIGH'}">
                                <span class="alert-high">HIGH</span>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>
        <c:if test="${empty lowStockItems}">
            <p>✓ All materials have sufficient stock levels.</p>
        </c:if>
    </div>
</body>
</html>
