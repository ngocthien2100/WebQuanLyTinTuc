<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách bản tin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<div class="reader-page">

    <header class="reader-topbar">
        <div class="reader-topbar__inner">
            <div>
                <div class="reader-brand__title">${category.name}</div>
                <div class="reader-brand__subtitle">Trang danh sách bản tin theo loại được chọn.</div>
            </div>
            <div class="reader-actions">
                <a href="${pageContext.request.contextPath}/home" class="reader-action">Trang chủ</a>
            </div>
        </div>
    </header>

    <main class="reader-main">
        <section class="reader-block">
            <h2 class="reader-block__title">Danh sách bản tin theo loại</h2>

            <div class="reader-news-list">
                <c:forEach var="n" items="${newsList}">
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
                            <p class="reader-news__excerpt">${fn:substring(n.content, 0, 220)}...</p>
                            <div class="reader-news__meta">
                                <span><fmt:formatDate value="${n.postedDate}" pattern="dd/MM/yyyy HH:mm"/></span>
                                <span>${n.viewCount} lượt xem</span>
                            </div>
                        </div>
                    </div>
                </c:forEach>

                <c:if test="${empty newsList}">
                    <div class="reader-empty">Chưa có bản tin nào thuộc danh mục này.</div>
                </c:if>
            </div>
        </section>
    </main>
</div>
</body>
</html>