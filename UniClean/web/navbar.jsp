<%-- 
    Document   : index
    Created on : 17 Jul 2026
    Author     : Kutlwano Setlhare
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<nav class="navbar">
    <div class="navbar-container">
        <a href="DashboardServlet" class="navbar-brand">
            <i class="fas fa-broom"></i>
            <span>UniClean</span>
        </a>
        
        <button class="navbar-toggle" onclick="toggleMenu()">
            <i class="fas fa-bars"></i>
        </button>
        
        <div class="navbar-menu" id="navbarMenu">
            <a href="DashboardServlet" class="nav-link ${pageContext.request.requestURI.contains('dashboard') ? 'active' : ''}">
                <i class="fas fa-chart-pie"></i> Dashboard
            </a>
            <a href="MaterialServelet" class="nav-link ${pageContext.request.requestURI.contains('materials') ? 'active' : ''}">
                <i class="fas fa-boxes"></i> Materials
            </a>
            <a href="SupplierServlet" class="nav-link ${pageContext.request.requestURI.contains('suppliers') ? 'active' : ''}">
                <i class="fas fa-truck"></i> Suppliers
            </a>
            <a href="CleanerServlet" class="nav-link ${pageContext.request.requestURI.contains('cleaners') ? 'active' : ''}">
                <i class="fas fa-users"></i> Cleaners
            </a>
            <a href="IssuanceServlet" class="nav-link ${pageContext.request.requestURI.contains('issuance') ? 'active' : ''}">
                <i class="fas fa-hand-holding"></i> Issuance
            </a>
            
            <c:if test="${sessionScope.user != null}">
                <span class="nav-user">
                    <i class="fas fa-user-circle"></i>
                    ${sessionScope.user.username}
                </span>
                <a href="LogoutServlet" class="btn btn-logout">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </c:if>
        </div>
    </div>
</nav>

<script>
    function toggleMenu() {
        var menu = document.getElementById('navbarMenu');
        if (menu.style.display === 'block') {
            menu.style.display = 'none';
        } else {
            menu.style.display = 'block';
        }
    }
</script>