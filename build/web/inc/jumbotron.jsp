<%@taglib uri = "http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!--Jumbotron -->
        <div id="jumbotronCarousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="4000">

            <!-- Nút tròn (indicators) -->
            <div class="carousel-indicators">
                <button type="button" data-bs-target="#jumbotronCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
                <button type="button" data-bs-target="#jumbotronCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
            </div>

            <!-- Các banner -->
            <div class="carousel-inner">
                <!-- Banner 1 -->
                <div class="carousel-item active">
                    <img src="assets/images/banner1.jpg" class="d-block w-100" alt="Banner 1" style="object-fit: cover; height: 400px;">
                </div>

                <!-- Banner 2 -->
                <div class="carousel-item">
                    <img src="assets/images/banner2.jpg" class="d-block w-100" alt="Banner 2" style="object-fit: cover; height: 400px;">
                </div>
            </div>
        </div>
        <style>
            .carousel-indicators [data-bs-target] {
                width: 10px;
                height: 10px;
                border-radius: 50%;
                background-color: rgba(255, 255, 255, 0.6);
            }
            .carousel-indicators .active {
                background-color: rgba(255, 255, 255, 0.9);
            }
        </style>