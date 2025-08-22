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
import java.util.List;
import model.Category;
import model.Product;

/**
 *
 * @author Admin
 */
@WebServlet(name = "chatbotServlet", urlPatterns = {"/chatbot"})
public class chatbotServlet extends HttpServlet {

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
            out.println("<title>Servlet chatbotServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet chatbotServlet at " + request.getContextPath() + "</h1>");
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
        response.setContentType("text/html; charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        String userMessage = request.getParameter("mess");
        String botReply = getBotReply(userMessage);

        response.getWriter().write(botReply);

    }

    private String getBotReply(String msg) {
        if (msg == null || msg.trim().isEmpty()) {
            return "Tôi có thể làm gì cho bạn!";
        }

        msg = msg.toLowerCase();

        // Lấy danh sách category
        List<Category> categories = Database.getCategoryDao().findAll();

        // Duyệt qua từng category, kiểm tra tên có trong msg không
        for (Category cat : categories) {
            String catName = cat.getName().toLowerCase();
            if (msg.contains(catName)) {
                List<Product> list = Database.getProductDao().findAll();
                if (list != null && !list.isEmpty()) {
                    StringBuilder sb = new StringBuilder();
                    sb.append("<div style='display:flex; flex-wrap:wrap; gap:15px;'>");
                    sb.append("<div class='chatbot-product-list'>");
                    for (Product p : list) {
                        if (p.getId_category() == cat.getId()) {
                            sb.append("<div class='chatbot-product'>")
                                    .append("<img src='assets/images/").append(p.getImage()).append("' alt='")
                                    .append(p.getName()).append("'/>")
                                    .append("<h4>").append(p.getName()).append("</h4>")
                                    .append("<p>").append(p.getPrice()).append(" VND</p>")
                                    .append("</div>");
                        }

                    }
                    sb.append("</div>");
                    sb.append("</div>");
                    return sb.toString();
                } else {
                    return "Hiện chưa có sản phẩm trong danh mục '" + cat.getName() + "'.";
                }
            }
        }

        // Các trường hợp khác
        if (msg.contains("xin chào") || msg.contains("chào")) {
            return "Xin chào bạn 👋, mình là Chatbot của website.";
        } else if (msg.contains("giỏ hàng")) {
            return "Bạn có thể xem giỏ hàng bằng cách nhấn vào biểu tượng 🛒 trên menu.";
        } else if (msg.contains("thanh toán")) {
            return "Để thanh toán, bạn hãy vào giỏ hàng và nhấn nút 'Thanh toán'.";
        } else if (msg.contains("cảm ơn")) {
            return "Rất vui được hỗ trợ bạn 😊.";
        }

        return "Xin lỗi, mình chưa hiểu ý bạn. Bạn có thể hỏi lại theo cách khác không?";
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
