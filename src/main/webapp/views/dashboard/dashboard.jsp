<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Tin tức</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
<div class="page-shell">
    <div class="layout-shell">
        <aside class="sidebar-panel">
            <div class="sidebar-brand">
                <div class="sidebar-brand__icon">📰</div>
                <div>
                <c:if test="${sessionScope.loginUser.role}">
                    <strong>News Admin</strong>
                    </c:if>
                    <span>Bảng thống kê</span>
                </div>
            </div>
            
            <div class="sidebar-section-title">Điều hướng</div>

            <nav class="sidebar-nav">
			    <a href="${pageContext.request.contextPath}/news/index">📰 Tin tức</a>
			    <c:if test="${sessionScope.loginUser.role}">
			    	<a href="${pageContext.request.contextPath}/dashboard" class="active">📊 THỐNG KÊ</a>
			    	<a href="${pageContext.request.contextPath}/category/index">🗂️ Danh mục</a>
			        <a href="${pageContext.request.contextPath}/user/index">👤 Người dùng</a>
			    </c:if>
			    <a href="${pageContext.request.contextPath}/home">🏠 Trang đọc giả</a>
			</nav>
			<div class="sidebar-section-title">Thông tin cá nhân</div>
			<div class="sidebar-stat">
			    <strong>${sessionScope.loginUser.fullname}</strong>
			    <span>${sessionScope.loginUser.email}</span>
			    <span>${sessionScope.loginUser.mobile}</span>
			</div>
			<a href="${pageContext.request.contextPath}/user/edit/${sessionScope.loginUser.idAuthor}"
			   class="action-link" style="margin-top:8px;">✏️ Cập nhật cá nhân</a>
			   
			   <div class="sidebar-section-title">Tổng quan</div>
            <div class="sidebar-summary">
                <div class="sidebar-stat">
                    <strong>${fn:length(list)}</strong>
                    <span>Bài viết đang được quản lý.</span>
                </div>
            </div>
            
        </aside>
			
		<div class="chart-container">
	        <h2>📊 THỐNG KÊ SỐ LƯỢNG BÀI VIẾT THEO DANH MỤC</h2>
	        <canvas id="myChart"></canvas>
	    </div>
	
	    <script>
	        const ctx = document.getElementById('myChart').getContext('2d');
	        const myChart = new Chart(ctx, {
	            type: 'bar', // Có thể đổi thành 'pie' nếu thích biểu đồ tròn
	            data: {
	                labels: [${chartLabels}], // Dữ liệu từ Servlet truyền sang
	                datasets: [{
	                    label: 'Số lượng bài viết',
	                    data: [${chartData}], // Dữ liệu từ Servlet truyền sang
	                    backgroundColor: 'rgba(54, 162, 235, 0.6)',
	                    borderColor: 'rgba(54, 162, 235, 1)',
	                    borderWidth: 1
	                }]
	            },
	            options: {
	                scales: { y: { beginAtZero: true } }
	            }
	        });
	    </script>

    </div>
</div>
</body>
</html>