<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<section class="min-vh-100 ">
    <div class="container py-3 ">
        <div class="row d-flex justify-content-center align-items-center">
            <div class="col">
                <div class="card card-registration my-4">
                    <div class="row g-0">
                        <div class="col-xl-6 d-none d-xl-block">
                            <img src="assets/images/bannerRegister.png"
                                 alt="Sample photo" class="img-fluid"
                                 style="border-top-left-radius: .55rem; border-bottom-left-radius: .55rem;" />
                        </div>

                        <div class="col-xl-6">
                            <div class="card-body p-md-5 text-black">
                                <h3 class="mb-5 text-uppercase">Thông tin đăng kí</h3>
                                <form action="" method="post">
                                    <div data-mdb-input-init class="form-outline mb-2">
                                        <div class="link-danger">${name_err}</div>
                                        <input type="text" name="name" class="form-control form-control-lg" value="${name}"/>
                                        <label class="form-label" for="form3Example1m">Họ tên</label>
                                    </div>

                                    <div data-mdb-input-init class="form-outline mb-2">
                                        <div class="link-danger">${email_err}</div>
                                        <input type="text" name="email" class="form-control form-control-lg" value="${email}"/>
                                        <label class="form-label" for="form3Example97">Email</label>
                                    </div>

                                    <div data-mdb-input-init class="form-outline mb-2">
                                        <div class="link-danger">${phone_err}</div>
                                        <input type="text" name="phone" class="form-control form-control-lg" value="${phone}"/>
                                        <label class="form-label" for="form3Example99">Số điện thoại</label>
                                    </div>

                                    <div data-mdb-input-init class="form-outline mb-2">
                                        <div class="link-danger">${pass1_err}</div>
                                        <input type="password" name="password1" class="form-control form-control-lg" />
                                        <label class="form-label" for="form3Example9">Mật khẩu</label>
                                    </div>

                                    <div data-mdb-input-init class="form-outline mb-2">
                                        <div class="link-danger">${pass2_err}</div>
                                        <input type="password" name="password2" class="form-control form-control-lg" />
                                        <label class="form-label" for="form3Example90">Nhập lại mật khẩu</label>
                                    </div>

                                    <div class="d-flex justify-content-end pt-3">
                                        <button type="submit" class="btn-register">Đăng kí</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<style>
    .card-registration .select-input.form-control[readonly]:not([disabled]) {
        font-size: 1rem;
        line-height: 2.15;
        padding-left: .75em;
        padding-right: .75em;
    }
    .card-registration .select-arrow {
        top: 13px;
    }
    .card-registration img {
        height: 100%;
        object-fit: cover;  /* Cắt và scale ảnh vừa khít box */
        object-position: left;    /* Giữ nguyên phần bên trái của ảnh, cắt bên phải */
    }

    body {
        background: linear-gradient(135deg, #faf7f2, #f5e6ca, #faf7f2);
    }

    .card-registration h3 {
        font-size: 2rem; /* chữ to, cân đối */
        font-weight: 700; /* đậm hiện đại */
        text-transform: uppercase; /* vẫn giữ in hoa */
        letter-spacing: 2px; /* tạo cảm giác sang trọng */
        color: #6c4f2d; /* nâu vàng sang trọng, nổi bật trên nền */
        text-align: center; /* căn giữa tiêu đề */
        margin-bottom: 2rem;
        position: relative;
    }
    .btn-register {
        background: linear-gradient(135deg, #d4af37, #f5e6ca); /* vàng kim sang trọng */
        color: #fff;
        font-size: 1.1rem;
        font-weight: 600;
        padding: 12px 32px;
        border: none;
        border-radius: 50px; /* bo tròn hiện đại */
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
        transition: all 0.3s ease-in-out;
    }

    .btn-register:hover {
        background: linear-gradient(135deg, #f5e6ca, #d4af37); /* đảo ngược màu khi hover */
        color: #fff;
        transform: translateY(-3px); /* hiệu ứng nhấc lên */
        box-shadow: 0 6px 15px rgba(0, 0, 0, 0.25);
    }

    .btn-register:active {
        transform: translateY(0); /* nhấn xuống */
        box-shadow: 0 3px 8px rgba(0, 0, 0, 0.2);
    }

</style>