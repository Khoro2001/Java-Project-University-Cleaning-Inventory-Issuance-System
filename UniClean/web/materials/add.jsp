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
        <h2>Add New Material</h2>
        <form action="/addMaterial" method="post">
            <label for="materialName">Name:</label><br>
            <input type="text" name="materialName" required="">
            <br><br>
            
            <label for="description">Description:</label><br>
            <input type="text" name="description">
            <br><br>
            
            <label for="quanity">Quantity:</label><br>
            <input type="text" name="quantity" required min="0">
            <br><br>
            
            <label for="reorderLevel">Reorder Level:</label><br>
            <input type="text" name="reorderLevel" required min="0">
            <br><br>
            
            <label for="unit">Unit(kg):</label><br>
            <input type="text" name="materialName" required="">
            <br><br>
            
            <input type="submit" value="Save Material">
            <a href="list.jsp">Cancel</a>
        </form>
    </body>
</html>
