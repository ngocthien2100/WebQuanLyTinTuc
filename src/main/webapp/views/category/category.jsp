<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Danh mục</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<div class="page-shell">
    <div class="layout-shell">
        <aside class="sidebar-panel">
            <div class="sidebar-brand">
                <div class="sidebar-brand__icon">🗂️</div>
                <div>
                <c:if test="${sessionScope.loginUser.role}">
                    <strong>News Admin</strong>
                    </c:if>
                    <span>Quản trị danh mục</span>
                </div>
            </div>
            
            <div class="sidebar-section-title">Điều hướng</div>

           <nav class="sidebar-nav">
			    <a href="${pageContext.request.contextPath}/news/index">📰 Tin tức</a>
			    <c:if test="${sessionScope.loginUser.role}">
			    	<a href="${pageContext.request.contextPath}/dashboard" >📊 THỐNG KÊ</a>
			    	<a href="${pageContext.request.contextPath}/category/index" class="active">🗂️ Danh mục</a>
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
                    <span>Tổng số danh mục hiện có.</span>
                </div>
            </div>
        </aside>

        <section class="main-panel">
            <header class="hero hero--compact">
                <div class="hero__inner">
                    <div>
                        <h1 class="hero__title">Quản lý Danh mục</h1>
                        <p class="hero__subtitle">Thêm, sửa, xóa và quản lý danh mục tin tức.</p>
                    </div>
                    <div class="hero__meta">
                        <span class="hero__pill">📚 ${fn:length(list)} danh mục</span>
                    </div>
                </div>
            </header>

            <div class="dashboard-stack">
                <section class="section">
                    <h2 class="section__title">Thông tin danh mục</h2>
                    <div class="form-card">
                        <form id="mainForm" action="${pageContext.request.contextPath}/category/create" method="post">
                            <div class="form-grid-2">
                                <div class="form-group">
                                    <label for="categoryId">Mã danh mục</label>
                                    <input id="categoryId" type="number" name="categoryId"
                                           value="${item.categoryId != 0 ? item.categoryId : ''}"
                                           placeholder="Tự động sinh" readonly>
                                </div>

                                <div class="form-group">
                                    <label for="name">Tên danh mục</label>
                                    <input id="name" type="text" name="name" value="${item.name}"
                                           placeholder="Nhập tên danh mục" required>
                                </div>
                            </div>

                            <div class="btn-group">
                                <button type="submit" class="btn btn-primary">💾 Thêm mới</button>
                                <button type="button" class="btn btn-primary" onclick="submitUpdate()">✏️ Cập nhật</button>
                                <a href="${pageContext.request.contextPath}/category/reset" class="btn btn-secondary">🔄 Làm mới</a>
                            </div>
                        </form>
                    </div>
                </section>

                <section class="section">
                    <h2 class="section__title">Danh sách danh mục</h2>
                    <div class="table-card">
                        <table>
                            <thead>
                            <tr>
                                <th>STT</th>
                                <th>Mã danh mục</th>
                                <th>Tên danh mục</th>
                                <th>Thao tác</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="c" items="${list}" varStatus="vs">
                                <tr>
                                    <td>${vs.count}</td>
                                    <td>${c.categoryId}</td>
                                    <td>${c.name}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/category/edit/${c.categoryId}" class="action-link">✏️ Sửa</a>
                                        <a href="#" class="action-link danger"
                                           onclick="if(confirm('Bạn có chắc muốn xóa danh mục này?')) { document.getElementById('del${c.categoryId}').submit(); } return false;">🗑️ Xóa</a>
                                        <form id="del${c.categoryId}" action="${pageContext.request.contextPath}/category/delete" method="post" style="display:none;">
                                            <input type="hidden" name="categoryId" value="${c.categoryId}">
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty list}">
                                <tr><td colspan="4" class="empty-state">Chưa có danh mục nào</td></tr>
                            </c:if>
                            </tbody>
                        </table>
                    </div>
                </section>
            </div>
        </section>
    </div>
</div>

<script>
    function submitUpdate() {
        const form = document.getElementById('mainForm');
        form.action = '${pageContext.request.contextPath}/category/update';
        form.submit();
    }
</script>
</body>
</html>