<%-- 
    Document   : list
    Created on : 18 Jul 2026, 19:49:33
    Author     : Eskim
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Supplier List</title>
    </head>
    <body>
        <h2>supplier list</h2>
        
        <a href="suppliers.add.jsp">Add new Material</a>
        
        <br><br>
        
        <form action="searchSupplier" method="GET">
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
                    <th>Contact Details</th>
                    <th>Phone Number</th>
                    <th>Email</th>
                    <th>Address</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
        <c:forEach var="s" items="${supplier}">
            <tr>
                <td><c:out value="${s.supplierId}" /></td>
                <td><c:out value="${s.suppName}" /></td>
                <td><c:out value="${s.suppContact}" /></td>
                <td><c:out value="${s.phone}" /></td>
                <td><c:out value="${s.email}" /></td>
                <td><c:out value="${s.address}" /></td>
                <td>
                    
                    <a href="editMaterial?id=${s.supplierID}">Edit</a>
                    | 
                    <a href="deleteMaterial?id=${s.supplierID}" onclick="return confirm('Are you sure you want to delete this cleaner?');">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
        </table>
    </body>
</html>
