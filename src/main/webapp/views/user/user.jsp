<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Người dùng</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<div class="page-shell">
    <div class="layout-shell">
        <aside class="sidebar-panel">
            <div class="sidebar-brand">
                <div class="sidebar-brand__icon">👤</div>
                <div>
                    <strong>News Admin</strong>
                    <span>Quản trị người dùng</span>
                </div>
            </div>

            <div class="sidebar-section-title">Điều hướng</div>
            <nav class="sidebar-nav">
			    <a href="${pageContext.request.contextPath}/news/index">📰 Tin tức</a>
			    <c:if test="${sessionScope.loginUser.role}">
			    	<a href="${pageContext.request.contextPath}/dashboard">📊 THỐNG KÊ</a>
			    	<a href="${pageContext.request.contextPath}/category/index">🗂️ Danh mục</a>
			        <a href="${pageContext.request.contextPath}/user/index" class="active">👤 Người dùng</a>
			    </c:if>
			    <a href="${pageContext.request.contextPath}/home">🏠 Trang đọc giả</a>
			</nav>
            
            <div class="sidebar-section-title">Thông tin cá nhân</div>
			<div class="sidebar-stat">
			    <strong>${sessionScope.loginUser.fullname}</strong>
			    <span>${sessionScope.loginUser.email}</span>
			    <span>${sessionScope.loginUser.mobile}</span>
			</div>
			

            <div class="sidebar-section-title">Tổng quan</div>
            <div class="sidebar-summary">
                <div class="sidebar-stat">
                    <strong>${fn:length(list)}</strong>
                    <span>Tổng số người dùng trong hệ thống.</span>
                </div>
            </div>
        </aside>

        <section class="main-panel">
            <header class="hero hero--compact">
                <div class="hero__inner">
                    <div>
                        <h1 class="hero__title">Quản lý Người dùng</h1>
                        <p class="hero__subtitle">Thêm, sửa, xóa tác giả và quản trị viên.</p>
                    </div>
                    <div class="hero__meta">
                        <span class="hero__pill">👥 ${fn:length(list)} người dùng</span>
                    </div>
                </div>
            </header>

            <div class="dashboard-stack">
                <section class="section">
                    <h2 class="section__title">Thông tin người dùng</h2>
                    <div class="form-card">
                        <form id="mainForm" action="${pageContext.request.contextPath}/user/create" method="post">
                            <div class="form-grid-2">
                                <div class="form-group">
                                    <label for="idAuthor">Mã tác giả</label>
                                    <input id="idAuthor" type="text" name="idAuthor" value="${item.idAuthor}"
                                           placeholder="VD: author01" required ${not empty item.idAuthor ? 'readonly' : ''}>
                                </div>

                                <div class="form-group">
                                    <label for="fullname">Họ và tên</label>
                                    <input id="fullname" type="text" name="fullname" value="${item.fullname}"
                                           placeholder="Nhập họ tên" required>
                                </div>
                            </div>

                            <div class="form-grid-3" style="margin-top:18px;">
                                <div class="form-group">
                                    <label for="password">Mật khẩu</label>
                                    <input id="password" type="password" name="password" value="${item.password}"
                                           placeholder="Nhập mật khẩu" required>
                                </div>

                                <div class="form-group">
                                    <label for="email">Email</label>
                                    <input id="email" type="email" name="email" value="${item.email}"
                                           placeholder="example@gmail.com">
                                </div>

                                <div class="form-group">
                                    <label for="mobile">Số điện thoại</label>
                                    <input id="mobile" type="text" name="mobile" value="${item.mobile}"
                                           placeholder="0912345678">
                                </div>
                            </div>

                            <div class="form-grid-3" style="margin-top:18px;">
                                <div class="form-group">
                                    <label for="birthday">Ngày sinh</label>
                                    <input id="birthday" type="date" name="birthday"
                                           value="<c:choose><c:when test='${not empty item.birthday}'><fmt:formatDate value='${item.birthday}' pattern='yyyy-MM-dd'/></c:when></c:choose>">
                                </div>

                                <div class="form-group">
                                    <label>Giới tính</label>
                                    <div class="radio-group">
                                        <label class="radio-option">
                                            <input type="radio" name="gender" value="1" ${item.gender ? 'checked' : (empty item.idAuthor ? 'checked' : '')}>
                                            Nam
                                        </label>
                                        <label class="radio-option">
                                            <input type="radio" name="gender" value="0" ${not item.gender && not empty item.idAuthor ? 'checked' : ''}>
                                            Nữ
                                        </label>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label>Vai trò</label>
                                    <div class="radio-group">
                                        <label class="radio-option">
                                            <input type="radio" name="role" value="0" ${not item.role && not empty item.idAuthor ? 'checked' : (empty item.idAuthor ? 'checked' : '')}>
                                            User
                                        </label>
                                        <label class="radio-option">
                                            <input type="radio" name="role" value="1" ${item.role ? 'checked' : ''}>
                                            Admin
                                        </label>
                                    </div>
                                </div>
                            </div>

                            <div class="btn-group">
                                <button type="submit" class="btn btn-primary">💾 Thêm mới</button>
                                <button type="button" class="btn btn-primary" onclick="submitUpdate()">✏️ Cập nhật</button>
                                <a href="${pageContext.request.contextPath}/user/reset" class="btn btn-secondary">🔄 Làm mới</a>
                            </div>
                        </form>
                    </div>
                </section>

                <section class="section">
                    <h2 class="section__title">Danh sách người dùng</h2>
                    <div class="table-card">
                        <table>
                            <thead>
                            <tr>
                                <th>#</th>
                                <th>Tác giả</th>
                                <th>Email</th>
                                <th>SĐT</th>
                                <th>Ngày sinh</th>
                                <th>Giới tính</th>
                                <th>Vai trò</th>
                                <th>Thao tác</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="u" items="${list}" varStatus="vs">
                                <tr>
                                    <td>${vs.count}</td>
                                    <td>${u.fullname} (${u.idAuthor})</td>
                                    <td>${u.email}</td>
                                    <td>${u.mobile}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty u.birthday}">
                                                <fmt:formatDate value="${u.birthday}" pattern="dd/MM/yyyy"/>
                                            </c:when>
                                            <c:otherwise>-</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.gender}">Nam</c:when>
                                            <c:otherwise>Nữ</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.role}">Admin</c:when>
                                            <c:otherwise>User</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/user/edit/${u.idAuthor}" class="action-link">✏️ Sửa</a>
                                        <a href="#" class="action-link danger"
                                           onclick="if(confirm('Bạn có chắc muốn xóa người dùng này?')) { document.getElementById('del_${u.idAuthor}').submit(); } return false;">🗑️ Xóa</a>
                                        <form id="del_${u.idAuthor}" action="${pageContext.request.contextPath}/user/delete" method="post" style="display:none;">
                                            <input type="hidden" name="idAuthor" value="${u.idAuthor}">
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty list}">
                                <tr><td colspan="8" class="empty-state">Chưa có người dùng nào</td></tr>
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
        const idInput = form.querySelector('input[name="idAuthor"]');
        if (idInput) idInput.removeAttribute('readonly');
        form.action = '${pageContext.request.contextPath}/user/update';
        form.submit();
    }
</script>
</body>
</html>