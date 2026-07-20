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
        <title>Adding Suppliers</title>
    </head>
    <body>
        <h2>Add New Supplier</h2>
        <form action="../addSupplier" method="post">
            <label for="supplierName">Name:</label><br>
            <input type="text" name="supplierName" required="">
            <br><br>
            
            <label for="contact">Contact Forms:</label><br>
            <input type="text" name="contact">
            <br><br>
            
            <label for="phone">Phone:</label><br>
            <input type="number" name="phone" required min="0">
            <br><br>
            
            <label for="email">Email:</label><br>
            <input type="text" name="email" required min="0">
            <br><br>
            
            <label for="address">Address:</label><br>
            <input type="text" name="address" required="">
            <br><br>
            
            <input type="submit" value="Save Supplier">
            <a href="list.jsp">Cancel</a>
        </form>
    </body>
</html>
