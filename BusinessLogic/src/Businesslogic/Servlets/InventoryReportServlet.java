package Businesslogic.Servlets;

import Businesslogic.DAO.InventoryDAO;
import Businesslogic.Models.InventoryReport;
import Businesslogic.Models.LowStockAlert;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "InventoryReportServlet", urlPatterns = {"/InventoryReportServlet"})
public class InventoryReportServlet extends HttpServlet {

    private InventoryDAO inventoryDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        inventoryDAO = new InventoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String reportType = request.getParameter("type");

        if (reportType == null || reportType.isEmpty()) {
            reportType = "inventory";
        }

        try {
            switch (reportType) {
                case "inventory":
                    showInventoryReport(request, response);
                    break;
                case "lowstock":
                    showLowStockReport(request, response);
                    break;
                default:
                    forwardError(request, response, "Invalid report type");
            }
        } catch (Exception e) {
            System.err.println("Error in InventoryReportServlet: " + e.getMessage());
            e.printStackTrace();
            forwardError(request, response, "Error generating report: " + e.getMessage());
        }
    }

    private void showInventoryReport(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<InventoryReport> reports = inventoryDAO.getInventoryReport();
            request.setAttribute("inventoryReports", reports);
            request.getRequestDispatcher("/reports/inventory_report.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Error fetching inventory report", e);
        }
    }

    private void showLowStockReport(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<LowStockAlert> lowStockItems = inventoryDAO.getLowStockItems();
            request.setAttribute("lowStockItems", lowStockItems);
            request.getRequestDispatcher("/reports/lowstock_report.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Error fetching low stock report", e);
        }
    }

    private void forwardError(HttpServletRequest request, HttpServletResponse response, String errorMessage)
            throws ServletException, IOException {
        request.setAttribute("errorMessage", errorMessage);
        request.getRequestDispatcher("/error.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Generates inventory and low-stock reports";
    }
}
