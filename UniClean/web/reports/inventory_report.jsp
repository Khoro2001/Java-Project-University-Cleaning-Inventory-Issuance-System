<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inventory Report</title>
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
        .search-form {
            margin: 20px 0;
            padding: 15px;
            background-color: #f9f9f9;
            border-radius: 5px;
        }
        .search-form input {
            padding: 8px;
            margin-right: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 300px;
        }
        .search-form button {
            padding: 8px 15px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .search-form button:hover {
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
        .status-ok {
            background-color: #d4edda;
            color: #155724;
            padding: 5px 10px;
            border-radius: 3px;
            font-weight: bold;
        }
        .status-low {
            background-color: #fff3cd;
            color: #856404;
            padding: 5px 10px;
            border-radius: 3px;
            font-weight: bold;
        }
        .status-critical {
            background-color: #f8d7da;
            color: #721c24;
            padding: 5px 10px;
            border-radius: 3px;
            font-weight: bold;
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
    </style>
</head>
<body>
    <div class="container">
        <h1>📊 Inventory Report</h1>
        <p>Current stock levels and reorder points for all materials</p>
        
        <div class="search-form">
            <form method="get" action="${pageContext.request.contextPath}/InventoryReportServlet">
                <input type="hidden" name="type" value="inventory">
                <input type="text" name="search" placeholder="Filter by material name" id="searchInput">
                <button type="submit">Search</button>
            </form>
        </div>

        <c:choose>
            <c:when test="${not empty inventoryReports}">
                <table>
                    <thead>
                        <tr>
                            <th>Material ID</th>
                            <th>Material Name</th>
                            <th>Description</th>
                            <th>Current Stock</th>
                            <th>Reorder Level</th>
                            <th>Unit</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="report" items="${inventoryReports}">
                            <tr>
                                <td>${report.materialID}</td>
                                <td>${report.materialName}</td>
                                <td>${report.description}</td>
                                <td>${report.currentStock}</td>
                                <td>${report.reorderLevel}</td>
                                <td>${report.unit}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${report.currentStock == 0}">
                                            <span class="status-critical">OUT OF STOCK</span>
                                        </c:when>
                                        <c:when test="${report.currentStock < report.reorderLevel}">
                                            <span class="status-low">LOW STOCK</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-ok">OK</span>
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
                    <p>No inventory data available</p>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="back-link">
            <a href="${pageContext.request.contextPath}/index.html">← Back to Dashboard</a>
        </div>
    </div>
</body>
</html>
