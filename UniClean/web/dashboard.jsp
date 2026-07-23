<%-- 
    Document   : dashboard
    Created on : 23 Jul 2026
    Author     : Kutlwano Setlhare
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    // Check if user is logged in (Member 1's session)
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Dashboard - UniClean</title>
        
        <!-- Font Awesome Icons -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
        
        <!-- Chart.js -->
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        
        <style>
            /* ===== RESET & BASE ===== */
            * { margin: 0; padding: 0; box-sizing: border-box; }
            body { 
                font-family: 'Inter', sans-serif; 
                background: #f0f2f5; 
                color: #1f2937; 
                line-height: 1.6;
            }
            
            /* ===== NAVIGATION ===== */
            .navbar {
                background: linear-gradient(135deg, #1a365d 0%, #2d3748 100%);
                padding: 0 30px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.15);
                position: sticky;
                top: 0;
                z-index: 1000;
            }
            .navbar-container {
                max-width: 1400px;
                margin: 0 auto;
                display: flex;
                justify-content: space-between;
                align-items: center;
                height: 70px;
            }
            .navbar-brand {
                display: flex;
                align-items: center;
                gap: 12px;
                color: #fff;
                font-size: 1.4rem;
                font-weight: 700;
                text-decoration: none;
            }
            .navbar-brand i { font-size: 1.8rem; color: #63b3ed; }
            .navbar-brand span { 
                background: linear-gradient(135deg, #63b3ed, #4299e1);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }
            .navbar-toggle {
                display: none;
                background: none;
                border: none;
                color: #fff;
                font-size: 1.5rem;
                cursor: pointer;
                padding: 8px;
            }
            .navbar-menu {
                display: flex;
                align-items: center;
                gap: 6px;
                flex-wrap: wrap;
            }
            .nav-link {
                color: #e2e8f0;
                text-decoration: none;
                padding: 8px 16px;
                border-radius: 8px;
                font-weight: 500;
                font-size: 0.9rem;
                transition: all 0.3s ease;
                display: flex;
                align-items: center;
                gap: 8px;
            }
            .nav-link:hover { background: rgba(255,255,255,0.1); color: #fff; }
            .nav-link.active { background: rgba(255,255,255,0.15); color: #fff; }
            .nav-user {
                color: #e2e8f0;
                padding: 8px 16px;
                display: flex;
                align-items: center;
                gap: 10px;
                font-size: 0.9rem;
                border-left: 1px solid rgba(255,255,255,0.1);
                margin-left: 8px;
            }
            .nav-user i { font-size: 1.2rem; color: #63b3ed; }
            .role-badge {
                background: #4F46E5;
                color: #fff;
                padding: 2px 12px;
                border-radius: 20px;
                font-size: 0.7rem;
                font-weight: 600;
                text-transform: uppercase;
            }
            .btn-logout {
                background: rgba(239, 68, 68, 0.15);
                color: #fca5a5;
                padding: 8px 16px;
                border-radius: 8px;
                text-decoration: none;
                font-weight: 500;
                font-size: 0.9rem;
                transition: all 0.3s ease;
                display: flex;
                align-items: center;
                gap: 8px;
                border: 1px solid rgba(239, 68, 68, 0.2);
            }
            .btn-logout:hover { background: rgba(239, 68, 68, 0.25); color: #fff; }
            
            /* ===== MAIN CONTAINER ===== */
            .main-container { max-width: 1400px; margin: 0 auto; padding: 24px 30px 60px; }
            
            /* ===== PAGE HEADER ===== */
            .page-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 20px 0 24px;
                border-bottom: 2px solid #e5e7eb;
                margin-bottom: 30px;
                flex-wrap: wrap;
                gap: 16px;
            }
            .header-left h1 {
                font-size: 1.8rem;
                font-weight: 700;
                color: #1f2937;
                display: flex;
                align-items: center;
                gap: 14px;
            }
            .header-left h1 i { 
                color: #4F46E5; 
                background: rgba(79, 70, 229, 0.1); 
                padding: 10px; 
                border-radius: 12px; 
            }
            .breadcrumb { color: #6b7280; font-size: 0.875rem; margin-top: 4px; margin-left: 52px; }
            .header-right { display: flex; align-items: center; gap: 16px; flex-wrap: wrap; }
            .date-time { 
                display: flex; 
                align-items: center; 
                gap: 8px; 
                background: #f3f4f6; 
                padding: 8px 16px; 
                border-radius: 10px; 
                font-size: 0.9rem; 
                color: #4b5563; 
            }
            .date-time i { color: #4F46E5; }
            
            /* ===== STATS CARDS ===== */
            .stats-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                gap: 20px;
                margin-bottom: 30px;
            }
            .stat-card {
                background: #fff;
                padding: 24px 28px;
                border-radius: 16px;
                box-shadow: 0 1px 3px rgba(0,0,0,0.08);
                display: flex;
                align-items: center;
                gap: 18px;
                border-left: 4px solid transparent;
                transition: all 0.3s ease;
                cursor: pointer;
            }
            .stat-card:hover { transform: translateY(-4px); box-shadow: 0 8px 25px rgba(0,0,0,0.1); }
            .stat-card-blue { border-left-color: #3B82F6; }
            .stat-card-green { border-left-color: #10B981; }
            .stat-card-yellow { border-left-color: #F59E0B; }
            .stat-card-purple { border-left-color: #8B5CF6; }
            .stat-icon {
                width: 56px;
                height: 56px;
                border-radius: 14px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.5rem;
                flex-shrink: 0;
            }
            .stat-card-blue .stat-icon { background: rgba(59, 130, 246, 0.1); color: #3B82F6; }
            .stat-card-green .stat-icon { background: rgba(16, 185, 129, 0.1); color: #10B981; }
            .stat-card-yellow .stat-icon { background: rgba(245, 158, 11, 0.1); color: #F59E0B; }
            .stat-card-purple .stat-icon { background: rgba(139, 92, 246, 0.1); color: #8B5CF6; }
            .stat-content { flex: 1; }
            .stat-content h3 { 
                font-size: 0.8rem; 
                font-weight: 600; 
                color: #6b7280; 
                text-transform: uppercase; 
                letter-spacing: 0.5px; 
                margin-bottom: 2px; 
            }
            .stat-number { font-size: 2rem; font-weight: 700; color: #1f2937; line-height: 1.2; }
            .stat-number.text-danger { color: #EF4444; }
            .stat-trend { font-size: 0.8rem; color: #6b7280; display: flex; align-items: center; gap: 4px; }
            .stat-trend .fa-arrow-up { color: #10B981; }
            
            /* ===== CHARTS ===== */
            .charts-row {
                display: grid;
                grid-template-columns: 2fr 1fr;
                gap: 25px;
                margin-bottom: 30px;
            }
            .chart-card {
                background: #fff;
                border-radius: 16px;
                box-shadow: 0 1px 3px rgba(0,0,0,0.08);
                padding: 24px;
            }
            .chart-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 16px;
                flex-wrap: wrap;
                gap: 10px;
            }
            .chart-header h3 { 
                font-size: 1rem; 
                font-weight: 600; 
                color: #374151; 
                display: flex; 
                align-items: center; 
                gap: 10px; 
            }
            .chart-header h3 i { color: #4F46E5; }
            .chart-body { height: 260px; position: relative; }
            
            /* ===== ALERTS ===== */
            .alerts-section {
                background: #fff;
                border-radius: 16px;
                box-shadow: 0 1px 3px rgba(0,0,0,0.08);
                padding: 24px;
                margin-bottom: 30px;
            }
            .section-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
                flex-wrap: wrap;
                gap: 10px;
            }
            .section-header h2 { 
                font-size: 1.15rem; 
                font-weight: 600; 
                color: #1f2937; 
                display: flex; 
                align-items: center; 
                gap: 10px; 
            }
            .section-header h2 i { color: #F59E0B; }
            .section-actions { display: flex; gap: 10px; }
            .alerts-container { display: flex; flex-direction: column; gap: 14px; }
            .alert-item {
                background: #f9fafb;
                border-radius: 12px;
                padding: 18px 22px;
                display: flex;
                align-items: center;
                gap: 18px;
                border-left: 4px solid #F59E0B;
                transition: all 0.3s ease;
            }
            .alert-item:hover { background: #f3f4f6; }
            .alert-critical { border-left-color: #EF4444; background: #FEF2F2; }
            .alert-critical:hover { background: #FEE2E2; }
            .alert-warning { border-left-color: #F59E0B; background: #FFFBEB; }
            .alert-warning:hover { background: #FEF3C7; }
            .alert-icon { font-size: 1.5rem; color: #F59E0B; flex-shrink: 0; }
            .alert-critical .alert-icon { color: #EF4444; }
            .alert-content { flex: 1; }
            .alert-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 6px;
                flex-wrap: wrap;
                gap: 8px;
            }
            .alert-header h4 { font-size: 1rem; font-weight: 600; color: #1f2937; }
            .alert-badge { 
                padding: 3px 12px; 
                border-radius: 20px; 
                font-size: 0.7rem; 
                font-weight: 600; 
                text-transform: uppercase; 
            }
            .badge-danger { background: #FEE2E2; color: #991B1B; }
            .badge-warning { background: #FEF3C7; color: #92400E; }
            .alert-details { 
                display: flex; 
                gap: 24px; 
                flex-wrap: wrap; 
                font-size: 0.85rem; 
                color: #6b7280; 
            }
            .alert-details strong { color: #4b5563; }
            .alert-actions { display: flex; gap: 8px; flex-shrink: 0; }
            
            /* ===== QUICK ACTIONS ===== */
            .quick-actions {
                background: #fff;
                border-radius: 16px;
                box-shadow: 0 1px 3px rgba(0,0,0,0.08);
                padding: 24px;
            }
            .quick-actions h3 { 
                font-size: 1rem; 
                font-weight: 600; 
                color: #1f2937; 
                margin-bottom: 16px; 
                display: flex; 
                align-items: center; 
                gap: 10px; 
            }
            .quick-actions h3 i { color: #4F46E5; }
            .action-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
                gap: 14px;
            }
            .quick-action-card {
                display: flex;
                flex-direction: column;
                align-items: center;
                padding: 18px 12px;
                background: #f9fafb;
                border-radius: 12px;
                text-decoration: none;
                color: #4b5563;
                transition: all 0.3s ease;
                border: 2px solid transparent;
            }
            .quick-action-card:hover {
                background: #f3f4f6;
                border-color: #4F46E5;
                transform: translateY(-3px);
            }
            .quick-action-card i { font-size: 2rem; color: #4F46E5; margin-bottom: 8px; }
            .quick-action-card span { font-weight: 500; font-size: 0.85rem; text-align: center; }
            
            /* ===== BUTTONS ===== */
            .btn {
                display: inline-flex;
                align-items: center;
                gap: 6px;
                padding: 8px 18px;
                border-radius: 8px;
                font-weight: 500;
                font-size: 0.875rem;
                border: none;
                cursor: pointer;
                transition: all 0.3s ease;
                text-decoration: none;
                font-family: inherit;
            }
            .btn-primary { background: #4F46E5; color: #fff; }
            .btn-primary:hover { background: #4338CA; }
            .btn-outline { background: transparent; color: #374151; border: 1px solid #d1d5db; }
            .btn-outline:hover { background: #f9fafb; }
            .btn-sm { padding: 4px 12px; font-size: 0.8rem; }
            
            /* ===== FOOTER ===== */
            .footer {
                background: #1f2937;
                color: #9ca3af;
                padding: 24px 30px;
                text-align: center;
                margin-top: 40px;
            }
            .footer-container { max-width: 1400px; margin: 0 auto; }
            .footer a { color: #63b3ed; text-decoration: none; }
            .footer a:hover { color: #93c5fd; text-decoration: underline; }
            .footer-links { margin-top: 8px; }
            .footer-divider { margin: 0 12px; color: #4b5563; }
            .footer-version { margin-top: 8px; font-size: 0.8rem; color: #6b7280; }
            
            /* ===== RESPONSIVE ===== */
            @media (max-width: 1024px) { .charts-row { grid-template-columns: 1fr; } }
            @media (max-width: 768px) {
                .navbar { padding: 0 16px; }
                .navbar-toggle { display: block; }
                .navbar-menu { 
                    display: none; 
                    flex-direction: column; 
                    width: 100%; 
                    padding: 16px 0; 
                    gap: 4px; 
                    background: #1a365d; 
                    border-radius: 0 0 12px 12px; 
                }
                .navbar-menu.active { display: flex; }
                .navbar-menu .nav-link { width: 100%; }
                .nav-user { border-left: none; margin-left: 0; padding: 8px 16px; }
                .main-container { padding: 16px; }
                .page-header { flex-direction: column; align-items: stretch; }
                .header-left h1 { font-size: 1.4rem; }
                .breadcrumb { margin-left: 46px; }
                .header-right { flex-direction: column; align-items: stretch; }
                .stats-grid { grid-template-columns: 1fr; }
                .alert-item { flex-direction: column; align-items: stretch; }
                .alert-actions { justify-content: flex-end; margin-top: 10px; }
                .action-grid { grid-template-columns: 1fr 1fr; }
            }
            @media (max-width: 480px) {
                .action-grid { grid-template-columns: 1fr; }
                .alert-details { flex-direction: column; gap: 4px; }
                .stat-card { padding: 18px 20px; }
                .stat-number { font-size: 1.5rem; }
            }
        </style>
    </head>
    <body>
        <!-- ===== NAVIGATION ===== -->
        <nav class="navbar">
            <div class="navbar-container">
                <a href="dashboard.jsp" class="navbar-brand">
                    <i class="fas fa-broom"></i>
                    <span>UniClean</span>
                </a>
                
                <button class="navbar-toggle" onclick="toggleMenu()">
                    <i class="fas fa-bars"></i>
                </button>
                
                <div class="navbar-menu" id="navbarMenu">
                    <a href="dashboard.jsp" class="nav-link active">
                        <i class="fas fa-chart-pie"></i> Dashboard
                    </a>
                    <a href="materials/list.jsp" class="nav-link">
                        <i class="fas fa-boxes"></i> Materials
                    </a>
                    <a href="suppliers/list.jsp" class="nav-link">
                        <i class="fas fa-truck"></i> Suppliers
                    </a>
                    <a href="cleaners/list.jsp" class="nav-link">
                        <i class="fas fa-users"></i> Cleaners
                    </a>
                    <a href="issuance/history.jsp" class="nav-link">
                        <i class="fas fa-hand-holding"></i> Issuance
                    </a>
                    
                    <span class="nav-user">
                        <i class="fas fa-user-circle"></i>
                        ${sessionScope.user.username}
                        <span class="role-badge">${sessionScope.user.role}</span>
                    </span>
                    <a href="LogoutServlet" class="btn btn-logout">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </a>
                </div>
            </div>
        </nav>

        <!-- ===== MAIN CONTENT ===== -->
        <div class="main-container">
            
            <!-- Page Header -->
            <div class="page-header">
                <div class="header-left">
                    <h1><i class="fas fa-chart-pie"></i> Dashboard</h1>
                    <p class="breadcrumb">Home / Dashboard</p>
                </div>
                <div class="header-right">
                    <div class="date-time">
                        <i class="far fa-calendar-alt"></i>
                        <span id="datetimeDisplay"></span>
                    </div>
                </div>
            </div>

            <!-- Stats Cards -->
            <div class="stats-grid">
                <div class="stat-card stat-card-blue" onclick="location.href='materials/list.jsp'">
                    <div class="stat-icon"><i class="fas fa-boxes"></i></div>
                    <div class="stat-content">
                        <h3>Total Materials</h3>
                        <p class="stat-number">156</p>
                        <span class="stat-trend"><i class="fas fa-arrow-up"></i> 12 new this month</span>
                    </div>
                </div>
                <div class="stat-card stat-card-green" onclick="location.href='cleaners/list.jsp'">
                    <div class="stat-icon"><i class="fas fa-users"></i></div>
                    <div class="stat-content">
                        <h3>Active Cleaners</h3>
                        <p class="stat-number">45</p>
                        <span class="stat-trend"><i class="fas fa-user-check"></i> 32 currently working</span>
                    </div>
                </div>
                <div class="stat-card stat-card-yellow" onclick="location.href='materials/list.jsp'">
                    <div class="stat-icon"><i class="fas fa-exclamation-triangle"></i></div>
                    <div class="stat-content">
                        <h3>Low Stock Alert</h3>
                        <p class="stat-number text-danger">8</p>
                        <span class="stat-trend">⚠️ Needs immediate attention!</span>
                    </div>
                </div>
                <div class="stat-card stat-card-purple" onclick="location.href='issuance/history.jsp'">
                    <div class="stat-icon"><i class="fas fa-clipboard-list"></i></div>
                    <div class="stat-content">
                        <h3>Today's Issuances</h3>
                        <p class="stat-number">23</p>
                        <span class="stat-trend"><i class="fas fa-calendar-day"></i> 5 pending approval</span>
                    </div>
                </div>
            </div>

            <!-- Charts -->
            <div class="charts-row">
                <div class="chart-card">
                    <div class="chart-header">
                        <h3><i class="fas fa-chart-line"></i> Monthly Issuance Trend</h3>
                    </div>
                    <div class="chart-body">
                        <canvas id="issuanceChart"></canvas>
                    </div>
                </div>
                <div class="chart-card">
                    <div class="chart-header">
                        <h3><i class="fas fa-chart-doughnut"></i> Material Distribution</h3>
                    </div>
                    <div class="chart-body">
                        <canvas id="materialChart"></canvas>
                    </div>
                </div>
            </div>

            <!-- Low Stock Alerts -->
            <div class="alerts-section">
                <div class="section-header">
                    <h2><i class="fas fa-bell"></i> Low Stock Alerts</h2>
                    <div class="section-actions">
                        <button class="btn btn-sm btn-primary" onclick="refreshAlerts()">
                            <i class="fas fa-sync-alt"></i> Refresh
                        </button>
                    </div>
                </div>
                
                <div class="alerts-container">
                    <div class="alert-item alert-critical">
                        <div class="alert-icon"><i class="fas fa-times-circle"></i></div>
                        <div class="alert-content">
                            <div class="alert-header">
                                <h4>Bleach Solution</h4>
                                <span class="alert-badge badge-danger">OUT OF STOCK</span>
                            </div>
                            <div class="alert-details">
                                <span><strong>Stock:</strong> 0 units</span>
                                <span><strong>Reorder Level:</strong> 20 units</span>
                            </div>
                        </div>
                        <div class="alert-actions">
                            <a href="materials/edit.jsp" class="btn btn-sm btn-primary"><i class="fas fa-edit"></i> Restock</a>
                        </div>
                    </div>
                    
                    <div class="alert-item alert-warning">
                        <div class="alert-icon"><i class="fas fa-exclamation-circle"></i></div>
                        <div class="alert-content">
                            <div class="alert-header">
                                <h4>Disinfectant Spray</h4>
                                <span class="alert-badge badge-warning">LOW STOCK</span>
                            </div>
                            <div class="alert-details">
                                <span><strong>Stock:</strong> 5 units</span>
                                <span><strong>Reorder Level:</strong> 15 units</span>
                            </div>
                        </div>
                        <div class="alert-actions">
                            <a href="materials/edit.jsp" class="btn btn-sm btn-primary"><i class="fas fa-edit"></i> Restock</a>
                        </div>
                    </div>
                    
                    <div class="alert-item alert-warning">
                        <div class="alert-icon"><i class="fas fa-exclamation-circle"></i></div>
                        <div class="alert-content">
                            <div class="alert-header">
                                <h4>Glass Cleaner</h4>
                                <span class="alert-badge badge-warning">LOW STOCK</span>
                            </div>
                            <div class="alert-details">
                                <span><strong>Stock:</strong> 3 units</span>
                                <span><strong>Reorder Level:</strong> 10 units</span>
                            </div>
                        </div>
                        <div class="alert-actions">
                            <a href="materials/edit.jsp" class="btn btn-sm btn-primary"><i class="fas fa-edit"></i> Restock</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="quick-actions">
                <h3><i class="fas fa-bolt"></i> Quick Actions</h3>
                <div class="action-grid">
                    <a href="materials/add.jsp" class="quick-action-card">
                        <i class="fas fa-plus-circle"></i>
                        <span>Add Material</span>
                    </a>
                    <a href="cleaners/add.jsp" class="quick-action-card">
                        <i class="fas fa-user-plus"></i>
                        <span>Add Cleaner</span>
                    </a>
                    <a href="issuance/add.jsp" class="quick-action-card">
                        <i class="fas fa-hand-holding"></i>
                        <span>New Issuance</span>
                    </a>
                    <a href="suppliers/add.jsp" class="quick-action-card">
                        <i class="fas fa-truck"></i>
                        <span>Add Supplier</span>
                    </a>
                </div>
            </div>
        </div>

        <!-- ===== FOOTER ===== -->
        <footer class="footer">
            <div class="footer-container">
                <p>&copy; 2024 UniClean Inventory System. All rights reserved.</p>
                <p class="footer-links">
                    <a href="mailto:support@uniclean.edu"><i class="fas fa-envelope"></i> support@uniclean.edu</a>
                    <span class="footer-divider">|</span>
                    <a href="#">Privacy Policy</a>
                    <span class="footer-divider">|</span>
                    <a href="#">Terms</a>
                </p>
                <p class="footer-version">Version 2.0.1</p>
            </div>
        </footer>

        <!-- ===== SCRIPTS ===== -->
        <script>
            // Toggle Mobile Menu
            function toggleMenu() {
                var menu = document.getElementById('navbarMenu');
                menu.classList.toggle('active');
            }

            // Update Date/Time
            function updateDateTime() {
                const now = new Date();
                const options = { 
                    weekday: 'short', 
                    year: 'numeric', 
                    month: 'short', 
                    day: 'numeric',
                    hour: '2-digit',
                    minute: '2-digit'
                };
                document.getElementById('datetimeDisplay').textContent = now.toLocaleDateString('en-US', options);
            }
            updateDateTime();
            setInterval(updateDateTime, 1000);

            // Charts
            document.addEventListener('DOMContentLoaded', function() {
                // Line Chart
                const ctx1 = document.getElementById('issuanceChart');
                if (ctx1) {
                    new Chart(ctx1, {
                        type: 'line',
                        data: {
                            labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
                            datasets: [{
                                label: 'Issuances',
                                data: [12, 19, 15, 22, 18, 25],
                                borderColor: '#4F46E5',
                                backgroundColor: 'rgba(79, 70, 229, 0.1)',
                                borderWidth: 3,
                                tension: 0.4,
                                fill: true,
                                pointBackgroundColor: '#4F46E5',
                                pointBorderColor: 'white',
                                pointBorderWidth: 2,
                                pointRadius: 5
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            plugins: { legend: { display: false } },
                            scales: {
                                y: { beginAtZero: true, grid: { color: 'rgba(0,0,0,0.05)' } },
                                x: { grid: { display: false } }
                            }
                        }
                    });
                }

                // Doughnut Chart
                const ctx2 = document.getElementById('materialChart');
                if (ctx2) {
                    new Chart(ctx2, {
                        type: 'doughnut',
                        data: {
                            labels: ['Cleaning Agents', 'Tools', 'Paper Products', 'Equipment'],
                            datasets: [{
                                data: [40, 25, 20, 15],
                                backgroundColor: ['#4F46E5', '#10B981', '#F59E0B', '#8B5CF6'],
                                borderWidth: 4,
                                borderColor: 'white'
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            plugins: {
                                legend: {
                                    position: 'bottom',
                                    labels: {
                                        padding: 20,
                                        usePointStyle: true,
                                        font: { size: 12 }
                                    }
                                }
                            },
                            cutout: '70%'
                        }
                    });
                }
            });

            // Refresh Alerts
            function refreshAlerts() {
                const btn = event.target.closest('button');
                btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Refreshing...';
                setTimeout(() => {
                    btn.innerHTML = '<i class="fas fa-sync-alt"></i> Refresh';
                }, 1000);
            }
        </script>
    </body>
</html>