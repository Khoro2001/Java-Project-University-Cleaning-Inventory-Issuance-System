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
        <title>Adding Cleaners</title>
    </head>
    <body>
        <h2>Add New Cleaner</h2>
        <form action="../addCleaner" method="post">
            <label for="firstName">Name:</label><br>
            <input type="text" name="firstName" required="">
            <br><br>
            
            <label for="lastName">Surname:</label><br>
            <input type="text" name="lastName">
            <br><br>
            
            <label for="contact">Contact Details</label><br>
            <input type="text" name="contact" required min="0">
            <br><br>
            
            <label for="department">Department:</label><br>
            <input type="text" name="department" required min="0">
            <br><br>
            
            <input type="submit" value="Save Cleaner">
            <a href="list.jsp">Cancel</a>
        </form>
    </body>
</html>
