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
                    <span>Quản trị tin tức</span>
                </div>
            </div>
			
			<div class="sidebar-section-title">Điều hướng</div>
			
            <nav class="sidebar-nav">
			    <a href="${pageContext.request.contextPath}/news/index" class="active">📰 Tin tức</a>
			    <c:if test="${sessionScope.loginUser.role}">
			    	<a href="${pageContext.request.contextPath}/dashboard">📊 THỐNG KÊ</a>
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
        
        <section class="main-panel">
            <header class="hero hero--compact">
                <div class="hero__inner">
                    <div>
                        <h1 class="hero__title">Quản lý Tin tức</h1>
                        <p class="hero__subtitle">Tạo, sửa, xóa bài viết và upload hình ảnh.</p>
                    </div>
                    <div class="hero__meta">
                        <span class="hero__pill">📰 ${fn:length(list)} bài viết</span>
                    </div>
                </div>
            </header>

            <div class="dashboard-stack">
                <section class="section">
                    <h2 class="section__title">Thông tin bài viết</h2>
                    <div class="form-card">
                        <form id="mainForm" action="${pageContext.request.contextPath}/news/create" method="post" enctype="multipart/form-data">
                            <input type="hidden" name="id" value="${item.id}">
                            <input type="hidden" name="imageOld" value="${item.image}">

                            <div class="form-group">
                                <label for="title">Tiêu đề</label>
                                <input id="title" type="text" name="title" value="${item.title}" required>
                            </div>

                            <div class="form-group">
                                <label for="content">Nội dung</label>
                                <textarea id="content" name="content" rows="6" required>${item.content}</textarea>
                            </div>

                            <c:choose>
						    <c:when test="${sessionScope.loginUser.role}">
						        <div class="form-group">
						            <label for="idAuthor">Tác giả</label>
						            <select id="idAuthor" name="idAuthor" required>
						                <option value="">-- Chọn tác giả --</option>
						                <c:forEach var="u" items="${userList}">
						                    <option value="${u.idAuthor}" <c:if test="${u.idAuthor == item.idAuthor}">selected</c:if>>
						                        ${u.fullname} (${u.idAuthor})
						                    </option>
						                </c:forEach>
						            </select>
						        </div>
						    </c:when>
						    <c:otherwise>
						        <div class="form-group">
						            <label>Tác giả</label>
						            <input type="text" value="${sessionScope.loginUser.fullname} (${sessionScope.loginUser.idAuthor})" readonly>
						            <input type="hidden" name="idAuthor" value="${sessionScope.loginUser.idAuthor}">
						        </div>
						    </c:otherwise>
						</c:choose>

                                <div class="form-group">
                                    <label for="categoryId">Danh mục</label>
                                    <select id="categoryId" name="categoryId" required>
                                        <option value="">-- Chọn danh mục --</option>
                                        <c:forEach var="cat" items="${categories}">
                                            <option value="${cat.categoryId}" <c:if test="${cat.categoryId == item.categoryId}">selected</c:if>>
                                                ${cat.name}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label for="postedDate">Ngày đăng</label>
                                    <input id="postedDate" type="datetime-local" name="postedDate"
                                           value="<c:choose><c:when test='${not empty item.postedDate}'><fmt:formatDate value='${item.postedDate}' pattern='yyyy-MM-dd&apos;T&apos;HH:mm'/></c:when></c:choose>">
                                </div>

                            <div class="form-grid-2">
                                <div class="form-group">
                                    <label for="imageFile">Hình ảnh</label>
                                    <input id="imageFile" type="file" name="imageFile" accept="image/*">
                                    <c:if test="${not empty item.image}">
                                        <div class="form-hint">Ảnh hiện tại: <strong>${item.image}</strong></div>
                                    </c:if>
                                </div>

                                <div class="form-group">
                                    <label for="viewCount">Lượt xem</label>
                                    <input id="viewCount" type="number" name="viewCount" value="${item.viewCount}" min="0">
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                    <input type="checkbox" name="home" ${item.home ? 'checked' : ''}>
                                    Hiển thị trang chủ
                                </label>
                            </div>

                            <div class="btn-group">
                                <button type="submit" class="btn btn-primary">💾 Thêm mới</button>
                                <button type="button" class="btn btn-primary" onclick="submitUpdate()">✏️ Cập nhật</button>
                                <a href="${pageContext.request.contextPath}/news/reset" class="btn btn-secondary">🔄 Làm mới</a>
                            </div>
                        </form>
                    </div>
                </section>

                <section class="section">
                    <h2 class="section__title">Danh sách bài viết</h2>
                    <div class="table-card">
                        <table>
                            <thead>
                            <tr>
                                <th>#</th>
                                <th>ID</th>
                                <th>Tiêu đề</th>
                                <th>Ảnh</th>
                                <th>Tác giả</th>
                                <th>Danh mục</th>
                                <th>Ngày đăng</th>
                                <th>Lượt xem</th>
                                <th>Trang chủ</th>
                                <th>Thao tác</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="n" items="${list}" varStatus="vs">
                                <tr>
                                    <td>${vs.count}</td>
                                    <td>${n.id}</td>
                                    <td>${n.title}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty n.image}">
                                                <img src="${pageContext.request.contextPath}/uploads/news/${n.image}" alt="${n.title}" style="width:60px;height:60px;object-fit:cover;border-radius:6px;">
                                            </c:when>
                                            <c:otherwise>-</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${n.idAuthor}</td>
                                    <td>${n.categoryId}</td>
                                    <td><fmt:formatDate value="${n.postedDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                    <td>${n.viewCount}</td>
                                    <td><c:choose><c:when test="${n.home}">Có</c:when><c:otherwise>Không</c:otherwise></c:choose></td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/news/edit/${n.id}" class="action-link">✏️ Sửa</a>
                                        <a href="#" class="action-link danger" onclick="if(confirm('Bạn có chắc muốn xóa tin này?')) { document.getElementById('del${n.id}').submit(); } return false;">🗑️ Xóa</a>
                                        <form id="del${n.id}" action="${pageContext.request.contextPath}/news/delete" method="post" style="display:none;">
                                            <input type="hidden" name="id" value="${n.id}">
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty list}">
                                <tr><td colspan="10" class="empty-state">Chưa có bài viết nào</td></tr>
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
        form.action = '${pageContext.request.contextPath}/news/update';
        form.submit();
    }
</script>
</body>
</html>