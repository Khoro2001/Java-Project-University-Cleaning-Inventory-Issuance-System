<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Low Stock Alerts</title>
    <style>
        .low-stock-container { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 20px; border-radius: 8px; margin: 20px 0; color: white; }
        .alerts-header { display: flex; align-items: center; margin-bottom: 15px; }
        .alerts-header h2 { margin: 0; font-size: 22px; }
        .alert-badge { background-color: rgba(255, 255, 255, 0.3); padding: 2px 8px; border-radius: 20px; margin-left: 10px; }
        .alert-item { padding: 12px; border-bottom: 1px solid rgba(255, 255, 255, 0.2); }
        .alert-item:last-child { border-bottom: none; }
        .material-name { font-weight: bold; font-size: 15px; }
        .alert-level { padding: 4px 8px; border-radius: 4px; font-weight: bold; font-size: 12px; }
        .badge-critical { background-color: #ff4757; }
        .badge-high { background-color: #ffa502; }
        .no-alerts { text-align: center; padding: 20px; opacity: 0.9; }
    </style>
</head>
<body>
    <div class="low-stock-container">
        <div class="alerts-header">
            <h2>⚠️ Stock Alerts</h2>
        </div>
        <%@ page import="java.util.List" %>
        <%@ page import="Businesslogic.DAO.InventoryDAO" %>
        <%@ page import="Businesslogic.Models.LowStockAlert" %>
        <%
            try {
                InventoryDAO dao = new InventoryDAO();
                List<LowStockAlert> alerts = dao.getLowStockItems();
                if (alerts != null && !alerts.isEmpty()) {
        %>
                    <span class="alert-badge"><%= alerts.size() %> items</span>
                    <%
                    for (LowStockAlert alert : alerts) {
                    %>
                    <div class="alert-item">
                        <div class="material-name"><%= alert.getMaterialName() %></div>
                        <div>Stock: <strong><%= alert.getCurrentStock() %></strong> <%= alert.getUnit() %> (Reorder: <%= alert.getReorderLevel() %>) - Needed: <strong><%= alert.getQuantityNeeded() %></strong></div>
                        <span class="alert-level <%= "CRITICAL".equals(alert.getAlertLevel()) ? "badge-critical" : "badge-high" %>"><%= alert.getAlertLevel() %></span>
                    </div>
                    <%
                    }
                } else {
            %>
                    <div class="no-alerts">
                        <span>✓ All materials have adequate stock</span>
                    </div>
            <%
                }
            } catch (Exception e) {
                System.err.println("Error loading alerts: " + e.getMessage());
            }
        %>
    </div>
</body>
</html>
