<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${news.title}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<div class="reader-page">

    <header class="reader-topbar">
        <div class="reader-topbar__inner">
            <div>
                <div class="reader-brand__title">${news.title}</div>
                <div class="reader-brand__subtitle">
                    <fmt:formatDate value="${news.postedDate}" pattern="dd/MM/yyyy HH:mm"/>
                    &nbsp;|&nbsp; ${news.viewCount} lượt xem
                </div>
            </div>
            <div class="reader-actions">
                <a href="${pageContext.request.contextPath}/home" class="reader-action">Trang chủ</a>
            </div>
        </div>
    </header>

    <main class="reader-main">
        <section class="reader-detail">
            <h2 class="reader-detail__title">${news.title}</h2>

            <div class="reader-detail__content">
                <c:if test="${not empty news.image}">
                    <img src="${pageContext.request.contextPath}/uploads/news/${news.image}" alt="${news.title}" class="reader-detail__image">
                </c:if>

                <div class="reader-detail__text">
                    ${news.content}
                </div>

                <div class="reader-detail__meta">
                    <span><strong>Ngày đăng:</strong> <fmt:formatDate value="${news.postedDate}" pattern="dd/MM/yyyy HH:mm"/></span>
                    <span><strong>Lượt xem:</strong> ${news.viewCount}</span>
                    <span><strong>Tác giả:</strong> ${news.idAuthor}</span>
                </div>
            </div>
        </section>

        <section class="reader-block">
            <h2 class="reader-block__title">Tin cùng loại</h2>

            <div class="reader-related">
                <c:forEach var="n" items="${relatedNews}">
                    <div class="reader-related__item">
                        <a href="${pageContext.request.contextPath}/detail?id=${n.id}" class="reader-related__title">${n.title}</a>
                        <div class="reader-related__meta">
                            <span><fmt:formatDate value="${n.postedDate}" pattern="dd/MM/yyyy HH:mm"/></span>
                            <span>${n.viewCount} lượt xem</span>
                        </div>
                    </div>
                </c:forEach>

                <c:if test="${empty relatedNews}">
                    <div class="reader-empty">Chưa có tin cùng loại.</div>
                </c:if>
            </div>
        </section>
    </main>
	    <div style="margin-top: 40px; border-top: 2px solid #eee; padding-top: 20px;">
	    <h3>💬 Bình luận (${comments.size()})</h3>
	    
	    <form action="${pageContext.request.contextPath}/comment/add" method="POST" style="margin-bottom: 30px;">
	        <input type="hidden" name="newsId" value="${news.id}" />
	        <input type="text" name="guestName" placeholder="Nhập tên của bạn..." required 
	               style="width: 100%; padding: 10px; margin-bottom: 10px; border: 1px solid #ccc; border-radius: 5px;">
	        <textarea name="content" placeholder="Chia sẻ suy nghĩ của bạn về bài viết này..." required rows="3" 
	               style="width: 100%; padding: 10px; margin-bottom: 10px; border: 1px solid #ccc; border-radius: 5px;"></textarea>
	        <button type="submit" style="background: #2563eb; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer;">Gửi bình luận</button>
	    </form>
	
	    <div style="display: flex; flex-direction: column; gap: 15px;">
	        <c:forEach var="cmt" items="${comments}">
	            <div style="background: #f8fafc; padding: 15px; border-radius: 8px; border-left: 4px solid #94a3b8;">
	                <strong style="color: #0f172a;">👤 ${cmt.guestName}</strong>
	                <span style="color: #64748b; font-size: 12px; margin-left: 10px;">🕒 ${cmt.createdDate}</span>
	                <p style="margin-top: 8px; margin-bottom: 0; color: #334155;">${cmt.content}</p>
	            </div>
	        </c:forEach>
	    </div>
	</div>
</div>
</body>
</html>