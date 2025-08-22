<%@taglib uri = "http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<div class="cart-container">
    <div class="cart-header">Giỏ hàng của bạn</div>

    <!-- duyệt sessionScope.cart -->
    <c:forEach var="item" items="${listCart}">
        <div class="cart-item d-flex align-items-center justify-content-between">
            <!-- ảnh sản phẩm -->
            <a href="product?id=${item.getProduct().getId()}" class="d-flex align-items-center gap-3" style="text-decoration: none; color: inherit">
                <img src="assets/images/${item.getProduct().getImage()}" alt="">
                <div>
                    <div class="cart-item-name">${item.getProduct().getName()}</div>
                    <div>Số lượng: ${item.getQuantity()}</div>
                    <div class="cart-item-price">
                        Thành tiền:
                        <fmt:formatNumber value="${item.getProduct().getPrice() * item.getQuantity()}" type="number" groupingUsed="true"/> VND
                    </div>
                </div>
            </a>

            <!-- nút xóa -->
            <form action="removecart" method="post">
                <input type="hidden" name="id_product" value="${item.getProduct().getId()}">
                <input type="hidden" name="quantity" value="${item.getQuantity()}">
                <button type="submit" class="btn-remove">Xóa</button>
            </form>
        </div>
    </c:forEach>

    <!-- footer -->
    <div class="cart-footer">

        <!-- Tổng tiền -->
        <c:set var="totalPrice" value="0" scope="page"/>
        <c:forEach var="item" items="${listCart}">
            <c:set var="totalPrice" value="${totalPrice + (item.getProduct().getPrice() * item.getQuantity())}" scope="page"/>
        </c:forEach>
        <div class="total-price">
            Tổng cộng: 
            <fmt:formatNumber value="${totalPrice}" type="number" groupingUsed="true"/> VND
        </div>
        
        <form action="clearcart" method="post" style="display:inline;">
            <button type="submit" class="btn-clear">Xóa tất cả</button>
        </form>
        <form action="checkout" method="post" style="display:inline;">
            <button type="submit" class="btn-checkout">Thanh toán</button>
        </form>
    </div>
</div>
<c:if test="${checkout != null}">
    <div class="custom-alert">
        ${checkout}
        <span class="close-btn" onclick="this.parentElement.style.display = 'none';">&times;</span>
    </div>
    <c:remove var="checkout" scope="session"/>
</c:if>

<style>
    .total-price {
        font-size: 18px;
        font-weight: bold;
        color: #d32f2f; /* đỏ cho nổi bật */
    }
    .cart-footer {
        margin-top: 20px;
        padding-top: 15px;
        border-top: 1px solid #ddd;
    }

    .custom-alert {
        position: fixed;
        top: 20px;
        right: 20px;
        background: linear-gradient(135deg, #4CAF50, #2E7D32);
        color: #fff;
        padding: 15px 20px;
        border-radius: 12px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        font-size: 16px;
        font-weight: 500;
        z-index: 9999;
        animation: slideIn 0.5s ease, fadeOut 0.5s ease 4s forwards;
    }

    .custom-alert .close-btn {
        margin-left: 15px;
        cursor: pointer;
        font-weight: bold;
        font-size: 18px;
    }

    @keyframes slideIn {
        from {
            opacity: 0;
            transform: translateX(100%);
        }
        to {
            opacity: 1;
            transform: translateX(0);
        }
    }

    @keyframes fadeOut {
        to {
            opacity: 0;
            transform: translateX(100%);
        }
    }

    .cart-container {
        max-width: 1000px;
        margin: 40px auto;
        background: #fff;
        border-radius: 12px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        padding: 20px;
    }
    .cart-header {
        font-size: 20px;
        font-weight: bold;
        color: #d4af37; /* màu chủ đạo website */
        margin-bottom: 20px;
        border-bottom: 2px solid #f5f5f5;
        padding-bottom: 10px;
    }
    .cart-item {
        border-bottom: 1px solid #f5f5f5;
        padding: 15px 0;
    }
    .cart-item img {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 8px;
        border: 1px solid #eee;
    }
    .cart-item-name {
        font-weight: 500;
        color: #333;
    }
    .cart-item-price {
        color: #d4af37; /* giá sản phẩm dùng màu chủ đạo */
        font-weight: bold;
    }
    .btn-remove {
        color: #fff;
        background: #dc3545; /* đỏ Bootstrap */
        border: none;
        padding: 5px 12px;
        border-radius: 6px;
        font-size: 14px;
    }
    .btn-remove:hover {
        background: #bb2d3b;
    }
    .cart-footer {
        text-align: right;
        margin-top: 20px;
    }
    .btn-clear, .btn-checkout {
        padding: 10px 18px;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        font-weight: 500;
    }
    .btn-clear {
        background: #6c757d; /* xám Bootstrap */
        color: #fff;
        margin-right: 10px;
    }
    .btn-clear:hover {
        background: #565e64;
    }
    .btn-checkout {
        background: #d4af37; /* màu chủ đạo */
        color: white;
    }
    .btn-checkout:hover {
        background: #b8962f;
    }
</style>
