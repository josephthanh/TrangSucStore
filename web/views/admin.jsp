<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
    <style>
        body { background: #f4f6f9; }
        .sidebar {
            width: 220px;
            position: fixed;
            top: 0; left: 0;
            height: 100%;
            background: #343a40;
            color: #fff;
            padding-top: 20px;
        }
        .sidebar a {
            display: block;
            color: #fff;
            padding: 10px 20px;
            text-decoration: none;
        }
        .sidebar a:hover {
            background: #495057;
        }
        .content {
            margin-left: 220px;
            padding: 20px;
        }
        .card {
            border-radius: 10px;
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <h4 class="text-center">Admin Panel</h4>
        <a href="admin">Dashboard</a>
        <a href="#">Quản lý sản phẩm</a>
        <a href="#">Quản lý người dùng</a>
        <a href="#">Quản lý đơn hàng</a>
        <a href="#s">Quản lý danh mục</a>
        <a href="logout">Đăng xuất</a>
    </div>

    <!-- Content -->
    <div class="content">
        <h2>Dashboard</h2>
        <div class="row">
            <div class="col-md-3">
                <div class="card bg-primary text-white p-3">
                    <h5>Sản phẩm</h5>
                    <h3>${productCount}</h3>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card bg-success text-white p-3">
                    <h5>Người dùng</h5>
                    <h3>${userCount}</h3>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card bg-warning text-white p-3">
                    <h5>Đơn hàng</h5>
                    <h3>${orderCount}</h3>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card bg-danger text-white p-3">
                    <h5>Doanh thu</h5>
                    <h3><fmt:formatNumber value="${totalRevenue}" type="number" groupingUsed="true"/> VND</h3>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
