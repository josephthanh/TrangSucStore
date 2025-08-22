<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri = "http://java.sun.com/jsp/jstl/core" prefix="c" %>
<section class="vh-100" style="background-color: #fdfdfd; border-top: 5px solid #C9A227;">
    <c:if test="${login2_err != null}">
        <div class="link-danger text-center pt-3 ">
            ${login2_err}
        </div>
        <c:remove var="login2_err" scope="session"/>
    </c:if>
    <div class="container py-4 h-100">
        <div class="row d-flex justify-content-center align-items-center h-100">
            <div class="col col-xl-10">
                <div class="card" style="border-radius: 1rem;">
                    <div class="row g-0">
                        <div class="col-md-6 col-lg-7 d-none d-md-block">
                            <img src="assets/images/login.jpg"
                                 alt="login form" class="img-fluid" style="height: 100%;          /* chiếm toàn bộ chiều cao card */
                                 width: 100%;           /* chiếm toàn bộ chiều rộng */
                                 object-fit: cover;     /* cắt ảnh vừa khung mà không méo */
                                 border-radius: 1rem 0 0 1rem;" />
                        </div>
                        <div class="col-md-6 col-lg-5 d-flex align-items-center" style="background-color: #FAF3E0;">
                            <div class="card-body p-4 p-lg-5 text-black">

                                <form action="" method="post">

                                    <div class="d-flex align-items-center mb-3 pb-1">
                                        <img src="assets/icons/logo.png" alt="Logo" style="width: 150px; height: auto;">
                                    </div>

                                    <h3 class="fw-normal mb-3 pb-3" style="letter-spacing: 1px; color:#C9A227 ">Chào mừng bạn trở lại</h3>

                                    <div class="link-danger">${login_err}</div>

                                    <div data-mdb-input-init class="form-outline mb-4">
                                        <input type="text" name="email" class="form-control form-control-lg" />
                                        <label class="form-label" for="form2Example17">Email</label>
                                    </div>

                                    <div data-mdb-input-init class="form-outline mb-4">
                                        <input type="password" name="password" class="form-control form-control-lg" />
                                        <label class="form-label" for="form2Example27">Mật khẩu</label>
                                    </div>

                                    <div class="pt-1 mb-4">
                                        <button data-mdb-button-init data-mdb-ripple-init class="btn btn-dark btn-lg btn-block" type="submit">Đăng nhập</button>
                                    </div>

                                    <a class="small text-muted" href="#!">Quên mật khẩu?</a>
                                    <p class="mb-5 pb-lg-2" style="color: #393f81;">Bạn chưa có tài khoản? <a href="register"
                                                                                                              style="color: #393f81;">Đăng kí</a></p>

                                </form>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>