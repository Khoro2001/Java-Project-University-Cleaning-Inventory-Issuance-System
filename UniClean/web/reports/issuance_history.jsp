<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Issuance History Report</title>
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
            border-bottom: 2px solid #28a745;
            padding-bottom: 10px;
        }
        .filter-form {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 5px;
            margin: 20px 0;
        }
        .filter-form input, .filter-form select {
            padding: 8px;
            margin-right: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .filter-form button {
            padding: 8px 15px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .filter-form button:hover {
            background-color: #218838;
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
            background-color: #28a745;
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
            color: #28a745;
            text-decoration: none;
            font-size: 14px;
        }
        .back-link a:hover {
            text-decoration: underline;
        }
        .summary {
            background-color: #d4edda;
            padding: 10px;
            border-radius: 4px;
            margin: 10px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📋 Issuance History Report</h1>
        <p>Log of all material issuances to cleaners</p>

        <div class="filter-form">
            <form method="get" action="${pageContext.request.contextPath}/IssuanceReportServlet">
                <input type="hidden" name="type" value="history">
                
                <label>Filter by Date Range:</label>
                <input type="date" name="startDate" id="startDate">
                <input type="date" name="endDate" id="endDate">
                
                <button type="submit">Filter</button>
                <a href="${pageContext.request.contextPath}/IssuanceReportServlet?type=history" style="margin-left: 10px; padding: 8px 15px; background-color: #6c757d; color: white; border-radius: 4px; text-decoration: none;">Reset</a>
            </form>
        </div>

        <c:if test="${not empty startDate and not empty endDate}">
            <div class="summary">
                <p>Filtered Results: <strong>${startDate}</strong> to <strong>${endDate}</strong></p>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty issuanceHistory}">
                <p><strong>Total Issuances: ${issuanceHistory.size()}</strong></p>
                <table>
                    <thead>
                        <tr>
                            <th>Issuance ID</th>
                            <th>Material Name</th>
                            <th>Cleaner Name</th>
                            <th>Quantity</th>
                            <th>Unit</th>
                            <th>Date Issued</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="record" items="${issuanceHistory}">
                            <tr>
                                <td>${record.issuanceID}</td>
                                <td>${record.materialName}</td>
                                <td>${record.cleanerName}</td>
                                <td>${record.quantityIssued}</td>
                                <td>${record.unit}</td>
                                <td>
                                    <fmt:formatDate value="${record.issueDate}" pattern="yyyy-MM-dd"/>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    <p>No issuance records found</p>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="back-link">
            <a href="${pageContext.request.contextPath}/index.html">← Back to Dashboard</a>
        </div>
    </div>
</body>
</html>
