<%-- 
    Document   : list
    Created on : 18 Jul 2026, 19:49:33
    Author     : Eskim
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h2>material inventory</h2>
        
        <a href="materials.add.jsp">Add new Material</a>
        
        <br><br>
        
        <form action="searchMaterial" method="GET">
            <label for="keyword">Search</label>
            <input type="text" id="keyword" name="keyword">
            <input type="submit" value="Search">
        </form>
        
        <br>
        
        <table border="1" cellpadding="5" cellapacing="0">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Description</th>
                    <th>Quantity</th>
                    <th>Reorder Level</th>
                    <th>Unit</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
        <c:forEach var="m" items="${materials}">
            <tr>
                <td><c:out value="${m.materialId}" /></td>
                <td><c:out value="${m.materialName}" /></td>
                <td><c:out value="${m.description}" /></td>
                <td><c:out value="${m.quantityAvailable}" /></td>
                <td><c:out value="${m.reorderLevel}" /></td>
                <td><c:out value="${m.unit}" /></td>
                <td>
                    
                    <a href="editMaterial?id=${m.materialId}">Edit</a>
                    | 
                    <a href="deleteMaterial?id=${m.materialId}" onclick="return confirm('Are you sure you want to delete this material?');">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
        </table>
    </body>
</html>
