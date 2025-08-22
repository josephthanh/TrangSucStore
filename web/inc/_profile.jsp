<%@taglib uri = "http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<section class="user-profile">
    <div class="profile-card">
        <div class="profile-left">
            <i class="fa-solid fa-circle-user"></i>
            <h2>${user.getName()}</h2>
            <p>Thành viên VIP</p>
        </div>
        <div class="profile-right">
            <h3>Thông tin cá nhân</h3>
            <div class="info-row"><strong>Họ tên:</strong> ${user.getName()}</div>
            <div class="info-row"><strong>Email:</strong> ${user.getEmail()}</div>
            <div class="info-row"><strong>Số điện thoại:</strong> ${user.getPhone()}</div>
            <div class="info-row"><strong>Địa chỉ:</strong> xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx</div>
        </div>
    </div>
</section>

<!-- FontAwesome icon -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

<style>
.user-profile {
    display: flex;
    justify-content: center;
    margin: 40px 0;
    font-family: "Segoe UI", sans-serif;
}

.profile-card {
    display: flex;
    max-width: 800px;
    width: 100%;
    border-radius: 20px;
    overflow: hidden;
    background: #fff;
    box-shadow: 0 8px 25px rgba(0,0,0,0.1);
}

.profile-left {
    flex: 1;
    background: linear-gradient(135deg, #0d6efd, #6610f2);
    color: #fff;
    text-align: center;
    padding: 30px 15px;
}

.profile-left i {
    font-size: 90px;
    margin-bottom: 15px;
}

.profile-left h2 {
    margin: 0;
    font-size: 22px;
}

.profile-left p {
    opacity: 0.9;
    margin-top: 8px;
}

.profile-right {
    flex: 2;
    padding: 30px;
}

.profile-right h3 {
    margin-bottom: 20px;
    font-size: 20px;
    color: #333;
    border-bottom: 2px solid #eee;
    padding-bottom: 6px;
}

.info-row {
    margin-bottom: 12px;
    font-size: 16px;
}

.info-row strong {
    display: inline-block;
    width: 120px;
    color: #555;
}
</style>
