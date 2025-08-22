/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Product;
import model.User;

/**
 *
 * @author Admin
 */
@WebServlet(name = "product", urlPatterns = {"/product"})
public class productServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet productServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet productServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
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
        request.setAttribute("title", "Product Page");
        String id_raw = request.getParameter("id");
        int id = Integer.parseInt(id_raw);

        // Lấy sản phẩm từ DB
        Product product = Database.getProductDao().getProductById(id);

        // Cũng có thể lưu trực tiếp product vào session
        request.getSession().setAttribute("product", product);

        // Chuyển tiếp sang product.js
        request.getRequestDispatcher("./views/product.jsp").include(request, response);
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

        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            request.getSession().setAttribute("login2_err", "Vui lòng đăng nhập trước khi mua hàng!");
            response.sendRedirect("login");
            return;
        } else {
            int id_product = Integer.parseInt(request.getParameter("id_product"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            int id_user = user.getId();
            if (Database.getProductOfUserDao().checkProductUser(id_user, id_product)) {
                Database.getProductOfUserDao().update(id_user, id_product, quantity);
            } else {
                Database.getProductOfUserDao().insert(id_user, id_product, quantity);
            }
            Integer cartCount = (Integer) request.getSession().getAttribute("cartCount");
            if (cartCount == null) {
                cartCount = 0;
            }
            cartCount += quantity;
            request.getSession().setAttribute("cartCount", cartCount);
            request.getSession().setAttribute("addedToCart", true);
            response.sendRedirect("product?id=" + id_product);
        }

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
