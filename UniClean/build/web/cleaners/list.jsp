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
        <title>Cleaner List</title>
    </head>
    <body>
        <h2>Cleaner List</h2>
        
        <a href="cleaners.add.jsp">Add new Cleaner</a>
        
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
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Contact</th>
                    <th>Department</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
        <c:forEach var="c" items="${cleaners}">
            <tr>
                <td><c:out value="${c.cleanerID}" /></td>
                <td><c:out value="${c.firstName}" /></td>
                <td><c:out value="${c.lastName}" /></td>
                <td><c:out value="${c.Contact}" /></td>
                <td><c:out value="${c.department}" /></td>
                <td>
                    
                    <a href="editMaterial?id=${c.cleanerId}">Edit</a>
                    | 
                    <a href="deleteMaterial?id=${c.cleanerId}" onclick="return confirm('Are you sure you want to delete this material?');">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
        </table>
    </body>
</html>
