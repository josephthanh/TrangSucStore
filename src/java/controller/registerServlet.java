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
import model.User;

/**
 *
 * @author Admin
 */
@WebServlet(name = "registerServlet", urlPatterns = {"/register"})
public class registerServlet extends HttpServlet {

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
            out.println("<title>Servlet registerServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet registerServlet at " + request.getContextPath() + "</h1>");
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
        request.setAttribute("title", "Register Page");
        request.getRequestDispatcher("./views/register.jsp").include(request, response);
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
        String name = request.getParameter("name");
        String password1 = request.getParameter("password1");
        String password2 = request.getParameter("password2");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        boolean x = true;
        request.getSession().setAttribute("name", name);
        request.getSession().setAttribute("email", email);
        request.getSession().setAttribute("phone", phone);

        request.getSession().removeAttribute("pass1_err");
        request.getSession().removeAttribute("pass2_err");
        request.getSession().removeAttribute("email_err");
        request.getSession().removeAttribute("phone_err");
        String er = "Trường này không được bỏ trống";
        if (!password1.equals(password2)) {
            request.getSession().setAttribute("pass2_err", "Mật khẩu không trùng khớp");
            x = false;
        }
        if (name=="") {
            request.getSession().setAttribute("name_err",er );
            x = false;
        }
        if (email=="") {
            request.getSession().setAttribute("email_err",er );
            x = false;
        }
        if (password1=="") {
            request.getSession().setAttribute("pass1_err",er );
            x = false;
        }
        if (phone=="") {
            request.getSession().setAttribute("phone_err",er );
            x = false;
        }
        if (Database.getUserDao().check(email)) {
            request.getSession().setAttribute("email_err", "Email này đã tồn tại");
            x = false;
        }
        if (Database.getUserDao().check(phone)) {
            request.getSession().setAttribute("phone_err", "Số điện thoại này đã tồn tại");
            x = false;
        }
        if (x) {
            Database.getUserDao().insert(name, email, phone, password1);
            User user = Database.getUserDao().find(email, password1);
            request.getSession().setAttribute("user", user);
            request.getSession().removeAttribute("name");
            request.getSession().removeAttribute("email");
            request.getSession().removeAttribute("phone");

            response.sendRedirect("home");
        } else {
            response.sendRedirect("register");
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
