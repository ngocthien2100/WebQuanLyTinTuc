<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ - Tin tức TTC</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<div class="reader-page">

    <header class="reader-topbar">
        <div class="reader-topbar__inner">
            <div>
                <div class="reader-brand__title">Trang tin tức TTC</div>
                <div class="reader-brand__subtitle">Tin nóng, tin mới nhất và các bài viết nổi bật.</div>
            </div>

            <div class="reader-actions">
                <a href="${pageContext.request.contextPath}/home" class="reader-action reader-action--active">Trang chủ</a>
                <a href="${pageContext.request.contextPath}/login" class="reader-action">Đăng nhập</a>
            </div>
        </div>
    </header>

    <main class="reader-main">
		<section class="reader-block">
		    <h2 class="reader-block__title">Danh mục</h2>
		    <div class="reader-categories">
		        <c:forEach var="c" items="${categories}">
		            <%-- 🔥 ĐÃ SỬA: Đổi từ ${c.id} thành ${c.categoryId} để khớp với Entity của bạn --%>
		            <a href="${pageContext.request.contextPath}/category-news?id=${c.categoryId}" class="reader-category">
		                ${c.name}
		            </a>
		        </c:forEach>
		    </div>
		</section>

        <section class="reader-block">
            <h2 class="reader-block__title">Tin nổi bật</h2>
            <div class="reader-news-list">
                <c:forEach var="n" items="${homeNews}">
                    <div class="reader-news">
                        <div class="reader-news__image-wrap">
                            <a href="${pageContext.request.contextPath}/detail?id=${n.id}">
                                <c:choose>
                                    <c:when test="${not empty n.image}">
                                        <img src="${pageContext.request.contextPath}/uploads/news/${n.image}" alt="${n.title}" class="reader-news__image">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="reader-news__image reader-news__image--placeholder">Ảnh</div>
                                    </c:otherwise>
                                </c:choose>
                            </a>
                        </div>

                        <div class="reader-news__content">
                            <h3 class="reader-news__title">
                                <a href="${pageContext.request.contextPath}/detail?id=${n.id}">${n.title}</a>
                            </h3>
                            
                            <%-- 🔥 ĐOẠN ĐÃ SỬA: Kiểm tra độ dài chuỗi content để tránh crash lỗi StringIndexOutOfBoundsException --%>
                            <p class="reader-news__excerpt">
                                <c:choose>
                                    <c:when test="${fn:length(n.content) > 220}">
                                        ${fn:substring(n.content, 0, 220)}...
                                    </c:when>
                                    <c:otherwise>
                                        ${n.content}
                                    </c:otherwise>
                                </c:choose>
                            </p>
                            
                            <div class="reader-news__meta">
                                <span><fmt:formatDate value="${n.postedDate}" pattern="dd/MM/yyyy HH:mm"/></span>
                                <span>${n.viewCount} lượt xem</span>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty homeNews}">
                    <div class="reader-empty">Chưa có tin nổi bật.</div>
                </c:if>
            </div>
        </section>

        <section class="reader-two-cols">
            <div class="reader-block">
                <h2 class="reader-block__title">Tin xem nhiều nhất</h2>
                <div class="reader-simple-list">
                    <c:forEach var="n" items="${topView}">
                        <div class="reader-simple-list__item">
                            <a href="${pageContext.request.contextPath}/detail?id=${n.id}">${n.title}</a>
                            <span>${n.viewCount} lượt xem</span>
                        </div>
                    </c:forEach>
                    <c:if test="${empty topView}">
                        <div style="color: #94a3b8; font-size: 14px;">Chưa có dữ liệu tin xem nhiều.</div>
                    </c:if>
                </div>
            </div>

            <div class="reader-block">
                <h2 class="reader-block__title">Tin mới nhất</h2>
                <div class="reader-simple-list">
                    <c:forEach var="n" items="${newest}">
                        <div class="reader-simple-list__item">
                            <a href="${pageContext.request.contextPath}/detail?id=${n.id}">${n.title}</a>
                            <span><fmt:formatDate value="${n.postedDate}" pattern="dd/MM/yyyy HH:mm"/></span>
                        </div>
                    </c:forEach>
                    <c:if test="${empty newest}">
                        <div style="color: #94a3b8; font-size: 14px;">Chưa có bài viết mới.</div>
                    </c:if>
                </div>
            </div>
        </section>
        
        <c:if test="${not empty historyNews}">
		    <section class="reader-block" style="margin-top: 30px;">
		        <h2 class="reader-block__title" style="color: var(--warning, #f59e0b);">🕒 Bài viết bạn đã xem gần đây</h2>
		        <div class="reader-simple-list">
		            <c:forEach var="n" items="${historyNews}">
		                <div class="reader-simple-list__item" style="border-left: 3px solid var(--warning, #f59e0b); padding-left: 10px;">
		                    <a href="${pageContext.request.contextPath}/detail?id=${n.id}">${n.title}</a>
		                    <span>Lượt xem: ${n.viewCount}</span>
		                </div>
		            </c:forEach>
		        </div>
		    </section>
		</c:if>

        <section class="reader-block">
            <h2 class="reader-block__title">Đăng ký nhận bản tin</h2>
            <div class="reader-newsletter">
                <form action="${pageContext.request.contextPath}/newsletter/register" method="post" class="reader-newsletter__form">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" placeholder="Nhập email của bạn" required>
                    <button type="submit" class="reader-button">Đăng ký</button>
                </form>
            </div>
        </section>
    </main>
</div>
</body>
</html>