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
        <title>Materials</title>
    </head>
    
        <h2>Edit Material</h2>


<form action="../updateMaterial" method="POST">

    <input type="hidden" name="materialId" value="<c:out value='${material.materialId}' />">

    <label for="materialName">Name:</label><br>
    <input type="text" id="materialName" name="materialName" value="<c:out value='${material.materialName}' />" required>
    <br><br>

    <label for="description">Description:</label><br>
    <input type="text" id="description" name="description" value="<c:out value='${material.description}' />">
    <br><br>

    <label for="quantity">Quantity:</label><br>
    <input type="number" id="quantity" name="quantity" value="<c:out value='${material.quantityAvailable}' />" required min="0">
    <br><br>

    <label for="reorderLevel">Reorder Level:</label><br>
    <input type="number" id="reorderLevel" name="reorderLevel" value="<c:out value='${material.reorderLevel}' />" required min="0">
    <br><br>

    <label for="unit">Unit:</label><br>
    <input type="text" id="unit" name="unit" value="<c:out value='${material.unit}' />">
    <br><br>

    <input type="submit" value="Update Material">
    <a href="../materials" style="margin-left: 10px;">Cancel</a>

</form>
    
</html>
