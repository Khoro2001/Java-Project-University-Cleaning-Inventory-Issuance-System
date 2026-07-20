
package Controller;
import Model.Issuance;
import DAO.IssuanceDAO;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Eskim
 */
@WebServlet(name = "IssuanceServlet", urlPatterns = {"/IssuanceServlet"})
public class IssuanceServlet extends HttpServlet {

    private IssuanceDAO dao;
    
    @Override
    public void init(){
        dao = new IssuanceDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        try{
            
            int materialID = Integer.parseInt(request.getParameter("materialID"));
            int cleanerID = Integer.parseInt(request.getParameter("cleanerID"));
            int quantityIssued = Integer.parseInt(request.getParameter("quantityIssued"));
            
            boolean issued = dao.issueStock(materialID, cleanerID, quantityIssued);
            
            if(issued){
                request.setAttribute("successMessage", "Successfully Issued Stock");
                response.sendRedirect("issuanceHistory");
            }else{
                request.setAttribute("errorMessage", "Insufficient Stock");
                response.sendRedirect("/error.jsp");
            }
            
        }catch(NumberFormatException e){
            request.setAttribute("errorMessage", "Invalid Numeric Input");
            response.sendRedirect("/error.jsp");
        }catch(Exception ex){
            ex.printStackTrace();
            request.setAttribute("errorMessage", "Insufficient Stock");
            response.sendRedirect("/error.jsp");
        }
        
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
