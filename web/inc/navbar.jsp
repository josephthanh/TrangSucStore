<%@taglib uri = "http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!--navbar -->
<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container-fluid">
        <!-- Menu trái -->
        <ul class="navbar-nav navbar-nav-left d-flex flex-row">
            <li class="nav-item">
                <a class="nav-link" href="home">
                    <i class="bi bi-house-door-fill me-1"></i> Trang chủ
                </a>
            </li>
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                    <i class="bi bi-grid-fill me-1"></i> Danh mục sản phẩm
                </a>
                <ul class="dropdown-menu">
                    <c:forEach var="category" items="${listCategory}">
                        <li>
                               <a class="dropdown-item" href="categories?id=${category.getId()}">
                                <c:out value="${category.getName()}"/>
                            </a>
                        </li>
                    </c:forEach>
                </ul>

            </li>
            <c:if test="${user == null}">
                <li class="nav-item">

                    <a class="nav-link" href="login">
                        <i class="bi bi-person-circle me-1"></i> Tài khoản
                    </a>
                </li>

            </c:if>
            <c:if test="${user != null}">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="bi bi-person-circle me-1" style="color:#C9A227; font-size:1.2rem;"></i> ${user.getName()}
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="profile">Hồ sơ</a></li>
                        <li><a class="dropdown-item" href="logout">Đăng xuất</a></li>
                    </ul>
                </li>

            </c:if>

            <li class="nav-item">
                <a class="nav-link" href="cart">
                    <span class="cart-icon">
                        <i class="bi bi-cart-fill me-1"></i> Giỏ hàng
                        <span class="cart-badge">
                            <c:out value="${user != null ? cartCount : 0}" />
                        </span>
                    </span>
                </a>
            </li>
        </ul>

        <!-- Logo giữa -->
        <a class="navbar-brand" href="home.jsp">
            <img src="assets/icons/logo.png" alt="Logo" >
        </a>

        <!-- Thanh tìm kiếm phải -->
        <form class="d-flex ms-auto search-form align-items-center" role="search">
            <div class="input-group">
                <span class="input-group-text bg-white border-0">
                    <i class="bi bi-search"></i>
                </span>
                <input class="form-control border-0" type="search" placeholder="Tìm kiếm..." aria-label="Search">
            </div>
        </form>
    </div>
</nav>
<style>
    /* Ẩn mũi tên dropdown */
    .nav-link.dropdown-toggle::after {
        display: none !important;
    }
</style>