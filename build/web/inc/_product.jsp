<%@taglib uri = "http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<section class="product-detail py-5">
    <div class="container">
        <div class="row align-items-center g-5">

            <!-- Ảnh sản phẩm -->
            <div class="col-md-6 text-center">
                <img src="assets/images/${product.getImage()}" alt="${product.getName()}" 
                     class=" product-img shadow-lg ">
            </div>

            <!-- Thông tin sản phẩm -->
            <div class="col-md-6">
                <h2 class="product-title mb-3">${product.getName()}</h2>
                <p class="product-price mb-4"><fmt:formatNumber value="${product.getPrice()}" type="number" groupingUsed="true"/> VND</p>

                <p class="product-description mb-4">
                    thông tin mô tả
                </p>


                <form action="" method="post">
                    <!-- id sản phẩm -->
                    <input type="hidden" name="id_product" value="${product.getId()}">

                    <!-- số lượng -->
                    <div class="d-flex align-items-center mb-3">
                        <label for="quantity" class="me-2 fw-bold">Số lượng:</label>
                        <input type="number"  name="quantity" value="1" min="1"
                               class="form-control w-auto" style="max-width: 100px;">
                    </div>

                    <!-- nút -->
                    <div class="d-flex gap-3">
                        <button type="submit"
                                class="btn btn-buy flex-grow-1">
                            <i class="fa-solid fa-cart-plus me-2"></i> 
                            Thêm vào giỏ hàng
                        </button>
                        <button type="button" onclick="location.href = 'cart'"  
                                class="btn btn-cart flex-grow-1">
                            <i class="fa-solid fa-bolt me-2"></i> Xem giỏ hàng
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</section>
<div class="position-fixed bottom-0 end-0 p-3" style="z-index: 11">
    <div id="cartToast" class="toast align-items-center text-white bg-success border-0" role="alert">
        <div class="d-flex">
            <div class="toast-body">
                ✅ Đã thêm sản phẩm vào giỏ hàng!
            </div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
        </div>
    </div>
</div>
<script>
    <% if (request.getSession().getAttribute("addedToCart") != null) { %>
                        var toastEl = document.getElementById('cartToast');
                        var toast = new bootstrap.Toast(toastEl);
                        toast.show();
    <% request.getSession().removeAttribute("addedToCart"); %>
    <% }%>
</script>

<style>
    .product-detail {
        background: linear-gradient(135deg, #faf7f2, #f5e6ca, #faf7f2);
        border-radius: 20px;
        padding: 50px 30px;
    }

    .product-img {
        height: 500px;
        object-fit: cover;
        border-radius: 20px;
        background-color: #fff;
    }

    .product-title {
        font-size: 2rem;
        font-weight: 600;
        color: #2c2c2c;
    }

    .product-price {
        font-size: 1.6rem;
        font-weight: bold;
        color: #d4af37; /* vàng kim sang trọng */
    }

    .product-description {
        font-size: 1rem;
        color: #555;
        line-height: 1.6;
    }

    .btn-buy, .btn-cart {
        font-size: 1.1rem;
        border-radius: 12px;
        padding: 12px 20px;
        transition: 0.3s;
    }

    .btn-buy {
        background-color: #d4af37;
        color: #fff;
        border: none;
    }
    .btn-buy:hover {
        background-color: #b8962f;
    }

    .btn-cart {
        background-color: #fff;
        color: #d4af37;
        border: 2px solid #d4af37;
    }
    .btn-cart:hover {
        background-color: #d4af37;
        color: #fff;
    }

    body {
        min-height: 100vh;         /* Chiều cao tối thiểu toàn màn hình */
        background: linear-gradient(135deg, #faf7f2, #f5e6ca, #faf7f2); /* hoặc màu bạn thích */
        background-size: cover;    /* Dàn đều background */
        background-attachment: fixed; /* Giữ cố định khi cuộn */
    }


</style>