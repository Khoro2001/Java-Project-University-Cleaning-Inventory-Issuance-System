<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Material Usage Report</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background-color: #f5f5f5; }
        .container { background-color: white; padding: 20px; border-radius: 8px; max-width: 1200px; margin: 0 auto; }
        h1 { color: #333; border-bottom: 2px solid #007bff; padding-bottom: 10px; }
        table { width: 100%; border-collapse: collapse; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #007bff; color: white; }
    </style>
</head>
<body>
    <div class="container">
        <h1>📊 Material Usage Report</h1>
        
        <c:if test="${not empty usageReports}">
            <p><strong>Report Period: ${startDate} to ${endDate}</strong></p>
            <table>
                <tr>
                    <th>Material Name</th>
                    <th>Total Used</th>
                    <th>Number of Issuances</th>
                    <th>Average per Issue</th>
                </tr>
                <c:forEach var="report" items="${usageReports}">
                    <tr>
                        <td>${report.materialName}</td>
                        <td>${report.totalQuantityUsed} ${report.unit}</td>
                        <td>${report.numberOfIssuances}</td>
                        <td><fmt:formatNumber value="${report.averageUsagePerIssue}" maxFractionDigits="2"/></td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>
    </div>
</body>
</html>
