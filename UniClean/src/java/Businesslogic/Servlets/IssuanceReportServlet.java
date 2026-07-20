package Businesslogic.Servlets;

import Businesslogic.DAO.IssuanceBusinessDAO;
import Businesslogic.Models.IssuanceHistory;
import Businesslogic.Models.MaterialUsageReport;

import java.io.IOException;
import java.sql.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "IssuanceReportServlet", urlPatterns = {"/IssuanceReportServlet"})
public class IssuanceReportServlet extends HttpServlet {

    private IssuanceBusinessDAO issuanceDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        issuanceDAO = new IssuanceBusinessDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String reportType = request.getParameter("type");

        if (reportType == null || reportType.isEmpty()) {
            reportType = "history";
        }

        try {
            switch (reportType) {
                case "history":
                    showIssuanceHistory(request, response);
                    break;
                case "usage":
                    showMaterialUsageReport(request, response);
                    break;
                case "material":
                    showIssuanceHistoryByMaterial(request, response);
                    break;
                case "daterange":
                    showIssuanceHistoryByDateRange(request, response);
                    break;
                default:
                    forwardError(request, response, "Invalid report type");
            }
        } catch (Exception e) {
            System.err.println("Error in IssuanceReportServlet: " + e.getMessage());
            e.printStackTrace();
            forwardError(request, response, "Error generating report: " + e.getMessage());
        }
    }

    private void showIssuanceHistory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<IssuanceHistory> history = issuanceDAO.getIssuanceHistory();
            request.setAttribute("issuanceHistory", history);
            request.getRequestDispatcher("/reports/issuance_history.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Error fetching issuance history", e);
        }
    }

    private void showIssuanceHistoryByDateRange(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String startDateStr = request.getParameter("startDate");
            String endDateStr = request.getParameter("endDate");

            if (startDateStr == null || endDateStr == null || startDateStr.isEmpty() || endDateStr.isEmpty()) {
                forwardError(request, response, "Start date and end date are required");
                return;
            }

            Date startDate = Date.valueOf(startDateStr);
            Date endDate = Date.valueOf(endDateStr);

            List<IssuanceHistory> history = issuanceDAO.getIssuanceHistoryByDateRange(startDate, endDate);
            request.setAttribute("issuanceHistory", history);
            request.setAttribute("startDate", startDateStr);
            request.setAttribute("endDate", endDateStr);
            request.getRequestDispatcher("/reports/issuance_history.jsp").forward(request, response);
        } catch (IllegalArgumentException e) {
            forwardError(request, response, "Invalid date format. Use YYYY-MM-DD");
        } catch (Exception e) {
            throw new ServletException("Error fetching issuance history by date range", e);
        }
    }

    private void showIssuanceHistoryByMaterial(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int materialID = Integer.parseInt(request.getParameter("materialID"));
            List<IssuanceHistory> history = issuanceDAO.getIssuanceHistoryByMaterial(materialID);
            request.setAttribute("issuanceHistory", history);
            request.setAttribute("materialID", materialID);
            request.getRequestDispatcher("/reports/issuance_history.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            forwardError(request, response, "Invalid material ID");
        } catch (Exception e) {
            throw new ServletException("Error fetching issuance history by material", e);
        }
    }

    private void showMaterialUsageReport(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String startDateStr = request.getParameter("startDate");
            String endDateStr = request.getParameter("endDate");

            if (startDateStr == null || endDateStr == null || startDateStr.isEmpty() || endDateStr.isEmpty()) {
                forwardError(request, response, "Start date and end date are required");
                return;
            }

            Date startDate = Date.valueOf(startDateStr);
            Date endDate = Date.valueOf(endDateStr);

            List<MaterialUsageReport> usageReports = issuanceDAO.getMaterialUsageReport(startDate, endDate);
            request.setAttribute("usageReports", usageReports);
            request.setAttribute("startDate", startDateStr);
            request.setAttribute("endDate", endDateStr);
            request.getRequestDispatcher("/reports/material_usage_report.jsp").forward(request, response);
        } catch (IllegalArgumentException e) {
            forwardError(request, response, "Invalid date format. Use YYYY-MM-DD");
        } catch (Exception e) {
            throw new ServletException("Error fetching material usage report", e);
        }
    }

    private void forwardError(HttpServletRequest request, HttpServletResponse response, String errorMessage)
            throws ServletException, IOException {
        request.setAttribute("errorMessage", errorMessage);
        request.getRequestDispatcher("/error.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Generates issuance history and material usage reports";
    }
}
