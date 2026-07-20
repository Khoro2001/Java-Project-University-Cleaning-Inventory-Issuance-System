<%-- 
    Document   : issuance
    Created on : 18 Jul 2026, 19:47:29
    Author     : Eskim
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Stock Issuances</title>
    </head>
    <body>
        <h2>Stock Issuance Registry</h2>

<a href="issuances/new.jsp">Issue New Stock</a>

<br><br>

<table border="1" cellpadding="5" cellspacing="0">
    <thead>
        <tr>
            <th>Issuance ID</th>
            <th>Material Name</th>
            <th>Quantity Issued</th>
            <th>Issued To (Cleaner/Staff)</th>
            <th>Issue Date</th>
            <th>Status/Notes</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="i" items="${issuances}">
            <tr>
                <td><c:out value="${i.issuanceId}" /></td>
                <td><c:out value="${i.materialName}" /></td>
                <td><c:out value="${i.quantityIssued}" /> <c:out value="${i.unit}" /></td>
                <td><c:out value="${i.cleanerName}" /></td>
                <td>
                    <fmt:formatDate value="${i.issueDate}" pattern="yyyy-MM-dd HH:mm" />
                </td>
                <td><c:out value="${i.notes}" /></td>
            </tr>
        </c:forEach>
        <c:if empty="${issuances}">
            <tr>
                <td colspan="6" style="text-align: center; color: gray;">No stock issuances recorded yet.</td>
            </tr>
        </c:if>
    </tbody>
</table>
    </body>
</html>
