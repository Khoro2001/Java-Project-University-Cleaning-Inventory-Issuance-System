<%-- 
    Low Stock Alerts Fragment
    This is a reusable JSP fragment that displays low stock alerts
    Include this fragment in the main dashboard using: <jsp:include page="/reports/low_stock_alerts.jsp" />
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    // Import necessary classes for the fragment
    Businesslogic.DAO.InventoryDAO inventoryDAO = new Businesslogic.DAO.InventoryDAO();
    java.util.List<Businesslogic.Models.LowStockAlert> lowStockItems = null;
    try {
        lowStockItems = inventoryDAO.getLowStockItems();
    } catch (Exception e) {
        System.err.println("Error fetching low stock items: " + e.getMessage());
    }
%>

<style>
    .low-stock-alerts-container {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 20px;
        border-radius: 8px;
        margin: 20px 0;
        color: white;
    }
    
    .alerts-header {
        display: flex;
        align-items: center;
        margin-bottom: 15px;
    }
    
    .alerts-header h2 {
        margin: 0;
        font-size: 22px;
        display: flex;
        align-items: center;
    }
    
    .alerts-header h2 span {
        margin-right: 10px;
        font-size: 28px;
    }
    
    .alert-count-badge {
        background-color: rgba(255, 255, 255, 0.3);
        padding: 2px 8px;
        border-radius: 20px;
        margin-left: 10px;
        font-size: 14px;
    }
    
    .alerts-list {
        max-height: 300px;
        overflow-y: auto;
        background-color: rgba(255, 255, 255, 0.1);
        border-radius: 4px;
        padding: 0;
    }
    
    .alert-item {
        padding: 12px 15px;
        border-bottom: 1px solid rgba(255, 255, 255, 0.2);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    
    .alert-item:last-child {
        border-bottom: none;
    }
    
    .alert-item-info {
        flex-grow: 1;
    }
    
    .alert-material-name {
        font-weight: bold;
        font-size: 15px;
        margin-bottom: 3px;
    }
    
    .alert-details {
        font-size: 13px;
        opacity: 0.9;
    }
    
    .alert-level-badge {
        padding: 4px 8px;
        border-radius: 4px;
        font-weight: bold;
        font-size: 12px;
        margin-left: 10px;
        white-space: nowrap;
    }
    
    .badge-critical {
        background-color: #ff4757;
    }
    
    .badge-high {
        background-color: #ffa502;
    }
    
    .badge-low {
        background-color: #ffd93d;
        color: #333;
    }
    
    .no-alerts-message {
        text-align: center;
        padding: 20px;
        opacity: 0.9;
        font-size: 14px;
    }
    
    .no-alerts-message span {
        font-size: 24px;
        margin-right: 10px;
    }
    
    .view-report-btn {
        display: inline-block;
        margin-top: 15px;
        padding: 8px 15px;
        background-color: rgba(255, 255, 255, 0.2);
        color: white;
        text-decoration: none;
        border-radius: 4px;
        border: 1px solid rgba(255, 255, 255, 0.5);
        transition: all 0.3s ease;
    }
    
    .view-report-btn:hover {
        background-color: rgba(255, 255, 255, 0.3);
        border-color: rgba(255, 255, 255, 0.8);
    }
</style>

<div class="low-stock-alerts-container">
    <div class="alerts-header">
        <h2>
            <span>⚠️</span> Stock Alerts
            <c:if test="${not empty lowStockItems}">
                <span class="alert-count-badge">${lowStockItems.size()} items</span>
            </c:if>
        </h2>
    </div>
    
    <c:choose>
        <c:when test="${not empty lowStockItems}">
            <div class="alerts-list">
                <c:forEach var="item" items="${lowStockItems}">
                    <div class="alert-item">
                        <div class="alert-item-info">
                            <div class="alert-material-name">${item.materialName}</div>
                            <div class="alert-details">
                                Stock: <strong>${item.currentStock}</strong> ${item.unit} 
                                (Reorder: ${item.reorderLevel}) 
                                - Needed: <strong>${item.quantityNeeded}</strong>
                            </div>
                        </div>
                        <div>
                            <c:choose>
                                <c:when test="${item.alertLevel == 'CRITICAL'}">
                                    <span class="alert-level-badge badge-critical">CRITICAL</span>
                                </c:when>
                                <c:when test="${item.alertLevel == 'HIGH'}">
                                    <span class="alert-level-badge badge-high">HIGH</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="alert-level-badge badge-low">LOW</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </c:forEach>
            </div>
            <a href="${pageContext.request.contextPath}/InventoryReportServlet?type=lowstock" class="view-report-btn">
                View Full Report →
            </a>
        </c:when>
        <c:otherwise>
            <div class="no-alerts-message">
                <span>✓</span> All materials have adequate stock levels
            </div>
        </c:otherwise>
    </c:choose>
</div>
