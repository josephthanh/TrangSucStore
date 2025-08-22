<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@taglib uri = "http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
        <c:forEach var="category" items="${listCategory}">
            <section>
                <div class="container my-5">
                    <header class="mb-4">
                        <div class="category-header">
                            <h3 class="category-heading">
                                <c:out value="${category.getName()}"/>
                            </h3>
                        </div>

                    </header>
                    <div class="row">
                        <c:forEach var="product" items="${listProduct}">
                            <c:if test="${category.getId()==product.getId_category() && product.isStatus()==true}">
                                <div class="col-lg-3 col-md-6 d-flex">
                                    <div class="card w-100 my-2 shadow-2-strong position-relative">
                                        <!-- Ribbon NEW -->
                                        <c:if test="${product.isStatus()==true}">
                                            <div class="ribbon"><span>NEW</span></div>
                                        </c:if>

                                        <!-- Ảnh sản phẩm -->
                                        <img src="assets/images/${product.getImage()}" class="card-img-top" style="aspect-ratio: 1/1"/>

                                        <div class="card-body d-flex flex-column">
                                            <h5 class="card-type"><c:out value="${product.getName()}"/></h5>

                                            <!-- Giá tiền góc phải -->
                                            <p class="product-price">
                                                <fmt:formatNumber value="${product.getPrice()}" type="number" groupingUsed="true"/> VND
                                            </p>

                                            <div class="card-footer d-flex align-items-center pt-3 px-0 pb-0 mt-auto">
                                                <a href="product?id=${product.getId()}" class="btn-add-cart">Chi tiết sản phẩm</a>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </div>
            </section>
        </c:forEach>
        <style>
            /* Ribbon NEW màu vàng gold */
            .ribbon {
                width: 90px;
                height: 90px;
                overflow: hidden;
                position: absolute;
                top: -5px;
                right: -5px;
                z-index: 1;
            }

            .ribbon span {
                position: absolute;
                display: block;
                width: 140px;
                padding: 4px 0;
                background: linear-gradient(135deg, #FFD700, #C9A227); /* vàng gold */
                color: #fff;
                font-weight: 600;
                letter-spacing: 1px;
                text-align: center;
                font-size: 12px;
                text-transform: uppercase;
                transform: rotate(45deg);
                top: 20px;
                right: -40px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.15);
                border-radius: 2px;
                text-shadow: 0 1px 2px rgba(0,0,0,0.2);
            }

            /* Giá tiền hiện đại */
            .product-price {
                font-family: 'Poppins', sans-serif; /* font hiện đại */
                font-size: 16px;
                font-weight: 600;
                color: #C9A227; /* vàng gold chủ đạo */
                text-align: right; /* đẩy sang phải */
                margin-top: auto;
            }
            /* Nút Add to cart sang trọng, lạ mắt */
            .btn-add-cart {
                display: inline-block;
                background: linear-gradient(135deg, #5B86E5, #36D1DC); /* xanh ngọc -> tím than */
                color: #fff;
                font-weight: 600;
                font-size: 14px;
                border: none;
                border-radius: 25px;
                padding: 8px 22px;
                transition: all 0.3s ease;
                box-shadow: 0 3px 6px rgba(0,0,0,0.15);
                text-transform: uppercase;
                letter-spacing: 0.5px;
                text-decoration: none;  /* xóa gạch chân */
                text-align: center;
                cursor: pointer;
            }

            .btn-add-cart:hover {
                background: linear-gradient(135deg, #36D1DC, #5B86E5); /* đảo gradient khi hover */
                transform: translateY(-2px) scale(1.05);
                box-shadow: 0 6px 12px rgba(0,0,0,0.25);
                color: #fff;
                text-decoration: none;
            }
            .category-header {
                position: relative;
                text-align: center;
                margin: 40px 0;
            }

            /* Đường line chạy ngang toàn trang */
            .category-header::before {
                content: "";
                position: absolute;
                top: 55%;
                left: 0;
                width: 100%;
                height: 2px;
                background: linear-gradient(90deg, #C9A227, #f1e1a6, #C9A227);
                z-index: 1;
            }

            /* Tiêu đề bọc bo tròn */
            .category-heading {
                position: relative;
                display: inline-block;
                padding: 10px 25px;
                background: #fff;
                border: 2px solid #C9A227;
                border-radius: 50px; /* Bo tròn hiện đại */
                font-size: 22px;
                font-weight: 600;
                color: #C9A227;
                text-transform: uppercase;
                letter-spacing: 1px;
                z-index: 2;
                font-family: 'Poppins', sans-serif;
            }
            .category-heading:hover {
                box-shadow: 0 4px 12px rgba(201,162,39,0.2);
                transform: scale(1.02);
                transition: all 0.3s ease;
            }


        </style>
