<%-- 
    Document   : edit
    Created on : 18 Jul 2026, 19:49:54
    Author     : Eskim
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Suppliers Edit</title>
    </head>
    
        <h2>Edit Suppliers</h2>


<form action="../updateSuppliers" method="POST">

    <input type="hidden" name="supplierId" value="<c:out value='${supplier.supplierId}' />">

    <label for="materialName">Name:</label><br>
    <input type="text" id="supplierName" name="supplierName" value="<c:out value='${supplier.suppName}' />" required>
    <br><br>

    <label for="description">Contact Forms:</label><br>
    <input type="text" id="contact" name="contact" value="<c:out value='${supplier.suppContact}' />">
    <br><br>

    <label for="phone">Phone Number:</label><br>
    <input type="number" id="phone" name="phone" value="<c:out value='${supplier.phone}' />" required min="0">
    <br><br>

    <label for="email">Email:</label><br>
    <input type="text" id="email" name="address" value="<c:out value='${supplier.address}' />" required min="0">
    <br><br>

    <label for="address">Address:</label><br>
    <input type="text" id="address" name="address" value="<c:out value='${supplier.address}' />">
    <br><br>

    <input type="submit" value="Update Supplier">
    <a href="../suppliers" style="margin-left: 10px;">Cancel</a>

</form>
    
</html>
