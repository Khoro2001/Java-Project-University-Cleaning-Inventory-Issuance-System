<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inventory Report</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background-color: #f5f5f5; }
        .container { background-color: white; padding: 20px; border-radius: 8px; max-width: 1200px; margin: 0 auto; }
        h1 { color: #333; border-bottom: 2px solid #007bff; padding-bottom: 10px; }
        table { width: 100%; border-collapse: collapse; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #007bff; color: white; }
        tr:nth-child(even) { background-color: #f9f9f9; }
        .status-ok { background-color: #d4edda; color: #155724; padding: 5px; border-radius: 3px; }
        .status-low { background-color: #fff3cd; color: #856404; padding: 5px; border-radius: 3px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>📊 Inventory Report</h1>
        <p>Current stock levels and reorder points for all materials</p>
        
        <c:if test="${not empty inventoryReports}">
            <table>
                <tr>
                    <th>Material ID</th>
                    <th>Material Name</th>
                    <th>Current Stock</th>
                    <th>Reorder Level</th>
                    <th>Unit</th>
                    <th>Status</th>
                </tr>
                <c:forEach var="report" items="${inventoryReports}">
                    <tr>
                        <td>${report.materialID}</td>
                        <td>${report.materialName}</td>
                        <td>${report.currentStock}</td>
                        <td>${report.reorderLevel}</td>
                        <td>${report.unit}</td>
                        <td>
                            <c:if test="${report.currentStock < report.reorderLevel}">
                                <span class="status-low">LOW STOCK</span>
                            </c:if>
                            <c:if test="${report.currentStock >= report.reorderLevel}">
                                <span class="status-ok">OK</span>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>
    </div>
</body>
</html>
