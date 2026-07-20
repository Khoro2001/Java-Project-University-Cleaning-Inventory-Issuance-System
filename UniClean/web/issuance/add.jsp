<%-- 
    Document   : add
    Created on : 18 Jul 2026, 19:49:43
    Author     : Eskim
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Adding Material</title>
    </head>
    <body>
        <h2>Record New Stock Issuance</h2>

<form action="../createIssuance" method="POST">

    <label for="materialId">Select Material:</label><br>
    <select id="materialId" name="materialId" required>
        <option value="">-- Choose Material --</option>
        <c:forEach var="m" items="${materials}">
            <option value="${m.materialId}">
                <c:out value="${m.materialName}" /> (Available: <c:out value="${m.quantityAvailable}" /> <c:out value="${m.unit}" />)
            </option>
        </c:forEach>
    </select>
    <br><br>

    <label for="cleanerId">Issued To (Cleaner):</label><br>
    <select id="cleanerId" name="cleanerId" required>
        <option value="">-- Choose Recipient --</option>
        <c:forEach var="c" items="${cleaners}">
            <option value="${c.cleanerId}">
                <c:out value="${c.firstName} ${c.lastName}" />
            </option>
        </c:forEach>
    </select>
    <br><br>

    <!-- Quantity to Deduct -->
    <label for="quantityIssued">Quantity to Issue:</label><br>
    <input type="number" id="quantityIssued" name="quantityIssued" required min="1">
    <br><br>

    <!-- Notes / Purpose -->
    <label for="notes">Notes / Purpose:</label><br>
    <textarea id="notes" name="notes" rows="4" cols="40" placeholder="e.g., Weekly floor cleaning supply replenishment..."></textarea>
    <br><br>

    <input type="submit" value="Confirm and Deduct Stock">
    <a href="../issuances" style="margin-left: 10px;">Cancel</a>

</form>
    </body>
</html>
