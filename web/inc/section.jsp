<%@taglib uri = "http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- Categories Section -->
        <section class="categories py-4">
            <div class="container">
                <h2 class="text-center mb-4" style="font-family:'Playfair Display', serif; font-weight:600; color:#C9A227;">
                    Bạn đang tìm gì hôm nay?
                </h2>
                <div class="row justify-content-center g-2">

                    <c:forEach var="category" items="${listCategory}">
                        <div class="col-4 col-md-2">
                            <a href="categories?id=${category.getId()}" class="text-decoration-none">
                                <div class="category-card text-center">
                                    <img src="assets/images/${category.getId()}.png" alt="${category.getName()}">
                                    <div class="category-title">
                                        <c:out value="${category.getName()}"/>
                                    </div>
                                </div>
                            </a>
                        </div>
                    </c:forEach>


                </div>
            </div>
        </section>
        <style>
            .category-card {
                padding: 5px;
                transition: transform 0.2s ease, box-shadow 0.2s ease;
                border-radius: 12px;
            }
            .category-card img {
                width: 100%;
                height: 200px;
                object-fit: contain;
                transition: transform 0.3s ease;
                border-radius: 17px;
            }
            .category-title {
                margin-top: 6px;
                font-family: 'Playfair Display', serif;
                font-size: 20px;
                font-weight: 500;
                color: #C9A227;
                text-transform: uppercase;
            }
            .category-card:hover {
                transform: translateY(-5px);
            }
            .category-card:hover img {
                transform: scale(1.05);
                filter: drop-shadow(0 0 6px rgba(201,162,39,0.5));
            }
        </style>