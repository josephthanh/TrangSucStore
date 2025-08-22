<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@taglib uri = "http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- Footer -->
        <footer class="footer">
            <div class="container py-5">
                <div class="row">
                    <!-- Cột 1: Logo & giới thiệu -->
                    <div class="col-lg-3 col-md-6 mb-4">
                        <h5 class="footer-logo">LDT Jewelry</h5>
                        <p class="footer-desc">
                            Tinh hoa trang sức – Tôn vinh vẻ đẹp và sự sang trọng của bạn.
                        </p>
                    </div>

                    <!-- Cột 2: Danh mục nhanh -->
                    <div class="col-lg-3 col-md-6 mb-4">
                        <h6 class="footer-title">Danh mục</h6>
                        <ul class="footer-links">
                            <c:forEach var="category" items="${listCategory}">
                                <li><a href="category?id=${category.getId()}"><c:out value="${category.getName()}"/></a></li>
                                </c:forEach>
                        </ul>
                    </div>

                    <!-- Cột 3: Chính sách -->
                    <div class="col-lg-3 col-md-6 mb-4">
                        <h6 class="footer-title">Chính sách</h6>
                        <ul class="footer-links">
                            <li><a href="#">Bảo hành & đổi trả</a></li>
                            <li><a href="#">Vận chuyển</a></li>
                            <li><a href="#">Thanh toán</a></li>
                            <li><a href="#">Bảo mật</a></li>
                        </ul>
                    </div>

                    <!-- Cột 4: Liên hệ -->
                    <div class="col-lg-3 col-md-6 mb-4">
                        <h6 class="footer-title">Liên hệ</h6>
                        <ul class="footer-contact">
                            <li><i class="fas fa-map-marker-alt"></i> 77 Nguyễn Huệ, phường Thuận Hóa, TP.Huế</li>
                            <li><i class="fas fa-phone-alt"></i> 1800 1234</li>
                            <li><i class="fas fa-envelope"></i> support@LDTJewelry.com</li>
                        </ul>
                        <div class="footer-social">
                            <a href="#"><i class="fab fa-facebook-f"></i></a>
                            <a href="#"><i class="fab fa-instagram"></i></a>
                            <a href="#"><i class="fab fa-youtube"></i></a>
                        </div>
                    </div>
                </div>

                <!-- Dòng bản quyền -->
                <div class="footer-bottom text-center mt-4">
                    <p>© 2025 LDT Jewelry. All Rights Reserved.</p>
                </div>
            </div>
        </footer>
        <!-- Font Awesome để có icon -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <style>
            .footer {
                background: #111; /* nền đen sang trọng */
                color: #ddd;
                font-family: 'Poppins', sans-serif;
            }

            .footer-logo {
                font-size: 22px;
                font-weight: 700;
                color: #C9A227; /* vàng gold */
                margin-bottom: 15px;
            }

            .footer-desc {
                font-size: 14px;
                line-height: 1.6;
                color: #bbb;
            }

            .footer-title {
                font-size: 16px;
                font-weight: 600;
                margin-bottom: 15px;
                color: #C9A227;
                text-transform: uppercase;
            }

            .footer-links {
                list-style: none;
                padding: 0;
            }

            .footer-links li {
                margin-bottom: 8px;
            }

            .footer-links a {
                color: #bbb;
                text-decoration: none;
                transition: color 0.3s ease;
            }

            .footer-links a:hover {
                color: #C9A227;
            }

            .footer-contact {
                list-style: none;
                padding: 0;
                font-size: 14px;
            }

            .footer-contact li {
                margin-bottom: 8px;
            }

            .footer-contact i {
                margin-right: 8px;
                color: #C9A227;
            }

            .footer-social a {
                display: inline-block;
                margin-right: 10px;
                font-size: 16px;
                color: #bbb;
                transition: color 0.3s ease, transform 0.3s ease;
            }

            .footer-social a:hover {
                color: #C9A227;
                transform: scale(1.2);
            }

            .footer-bottom {
                border-top: 1px solid #333;
                padding-top: 15px;
                font-size: 13px;
                color: #888;
            }

        </style>
            </body>
</html>
