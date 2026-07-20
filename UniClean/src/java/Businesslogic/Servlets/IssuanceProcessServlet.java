package Businesslogic.Servlets;

import Businesslogic.DAO.IssuanceBusinessDAO;
import Businesslogic.Exceptions.InsufficientStockException;
import Businesslogic.Exceptions.InvalidQuantityException;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "IssuanceProcessServlet", urlPatterns = {"/IssuanceProcessServlet"})
public class IssuanceProcessServlet extends HttpServlet {

    private IssuanceBusinessDAO issuanceDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        issuanceDAO = new IssuanceBusinessDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("issue".equals(action)) {
            processIssuance(request, response);
        } else {
            forwardError(request, response, "Invalid action");
        }
    }

    private void processIssuance(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int materialID = Integer.parseInt(request.getParameter("materialID"));
            int cleanerID = Integer.parseInt(request.getParameter("cleanerID"));
            int quantityIssued = Integer.parseInt(request.getParameter("quantityIssued"));

            boolean success = issuanceDAO.issueStockWithValidation(materialID, cleanerID, quantityIssued);

            if (success) {
                request.setAttribute("successMessage", "Material successfully issued to cleaner");
                request.getRequestDispatcher("/issuance/issuanceSuccess.jsp").forward(request, response);
            } else {
                forwardError(request, response, "Failed to process issuance. Please try again.");
            }

        } catch (NumberFormatException e) {
            forwardError(request, response, "Invalid input: All fields must be numeric");
        } catch (InvalidQuantityException e) {
            forwardError(request, response, "Invalid quantity: " + e.getMessage());
        } catch (InsufficientStockException e) {
            String errorMsg = String.format(
                "Insufficient stock available. Available: %d, Requested: %d",
                e.getAvailableQuantity(),
                e.getRequestedQuantity()
            );
            forwardError(request, response, errorMsg);
        } catch (Exception e) {
            System.err.println("Unexpected error in processIssuance: " + e.getMessage());
            e.printStackTrace();
            forwardError(request, response, "An unexpected error occurred: " + e.getMessage());
        }
    }

    private void forwardError(HttpServletRequest request, HttpServletResponse response, String errorMessage)
            throws ServletException, IOException {
        request.setAttribute("errorMessage", errorMessage);
        request.getRequestDispatcher("/error.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Handles material issuance with business logic validation";
    }
}
