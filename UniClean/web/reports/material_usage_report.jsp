<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Material Usage Report</title>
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
            max-width: 1200px;
            margin: 0 auto;
        }
        h1 {
            color: #333;
            border-bottom: 2px solid #007bff;
            padding-bottom: 10px;
        }
        .filter-form {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 5px;
            margin: 20px 0;
        }
        .filter-form input {
            padding: 8px;
            margin-right: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .filter-form button {
            padding: 8px 15px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .filter-form button:hover {
            background-color: #0056b3;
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
            background-color: #007bff;
            color: white;
            font-weight: bold;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f0f0f0;
        }
        .no-data {
            text-align: center;
            padding: 30px;
            color: #666;
            font-size: 16px;
        }
        .back-link {
            margin-top: 20px;
        }
        .back-link a {
            color: #007bff;
            text-decoration: none;
            font-size: 14px;
        }
        .back-link a:hover {
            text-decoration: underline;
        }
        .summary {
            background-color: #d1ecf1;
            padding: 15px;
            border-radius: 4px;
            margin: 20px 0;
            border-left: 4px solid #17a2b8;
        }
        .summary p {
            margin: 5px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📊 Material Usage Report</h1>
        <p>Aggregate usage of materials over a specified timeframe</p>

        <div class="filter-form">
            <form method="get" action="${pageContext.request.contextPath}/IssuanceReportServlet">
                <input type="hidden" name="type" value="usage">
                
                <label>Select Date Range:</label>
                <input type="date" name="startDate" id="startDate" required>
                <input type="date" name="endDate" id="endDate" required>
                
                <button type="submit">Generate Report</button>
            </form>
        </div>

        <c:if test="${not empty startDate and not empty endDate}">
            <div class="summary">
                <p><strong>Report Period:</strong> ${startDate} to ${endDate}</p>
                <p><strong>Total Materials Tracked:</strong> ${usageReports.size()}</p>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty usageReports}">
                <table>
                    <thead>
                        <tr>
                            <th>Material ID</th>
                            <th>Material Name</th>
                            <th>Total Quantity Used</th>
                            <th>Number of Issuances</th>
                            <th>Average per Issuance</th>
                            <th>Unit</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="report" items="${usageReports}">
                            <tr>
                                <td>${report.materialID}</td>
                                <td>${report.materialName}</td>
                                <td>${report.totalQuantityUsed}</td>
                                <td>${report.numberOfIssuances}</td>
                                <td>
                                    <fmt:formatNumber value="${report.averageUsagePerIssue}" maxFractionDigits="2"/>
                                </td>
                                <td>${report.unit}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    <c:choose>
                        <c:when test="${empty startDate or empty endDate}">
                            <p>Please select a date range and click "Generate Report" to view material usage data</p>
                        </c:when>
                        <c:otherwise>
                            <p>No usage data found for the selected period</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="back-link">
            <a href="${pageContext.request.contextPath}/index.html">← Back to Dashboard</a>
        </div>
    </div>
</body>
</html>
