<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Issuance History</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background-color: #f5f5f5; }
        .container { background-color: white; padding: 20px; border-radius: 8px; max-width: 1200px; margin: 0 auto; }
        h1 { color: #333; border-bottom: 2px solid #28a745; padding-bottom: 10px; }
        table { width: 100%; border-collapse: collapse; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #28a745; color: white; }
    </style>
</head>
<body>
    <div class="container">
        <h1>📋 Issuance History Report</h1>
        
        <c:if test="${not empty issuanceHistory}">
            <table>
                <tr>
                    <th>Material Name</th>
                    <th>Cleaner Name</th>
                    <th>Quantity</th>
                    <th>Date Issued</th>
                </tr>
                <c:forEach var="record" items="${issuanceHistory}">
                    <tr>
                        <td>${record.materialName}</td>
                        <td>${record.cleanerName}</td>
                        <td>${record.quantityIssued} ${record.unit}</td>
                        <td><fmt:formatDate value="${record.issueDate}" pattern="yyyy-MM-dd"/></td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>
    </div>
</body>
</html>
