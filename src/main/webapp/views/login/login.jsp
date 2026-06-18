<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập – TTC News</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<div class="page-shell login-shell">
    <div class="login-grid">
        <aside class="login-aside">
            <div class="login-aside__inner">
                <div>
                    <div class="login-aside__brand">
                        <span class="login-aside__brand-icon">✦</span>
                        <span>TTC News</span>
                    </div>
                    <h2>Quản lý nội dung, danh mục và tác giả trong một không gian gọn gàng.</h2>
                    <p>Thiết kế theo phong cách hiện đại, trực quan và dễ dùng cho thao tác hằng ngày.</p>

                    <div class="login-points">
                        <div class="login-point">• Điều hướng rõ ràng cho quản trị viên và biên tập viên</div>
                        <div class="login-point">• Form tối giản, dễ nhìn trên cả máy tính và màn hình nhỏ</div>
                        <div class="login-point">• Trải nghiệm đồng bộ với toàn bộ trang CRUD của hệ thống</div>
                    </div>
                </div>

                <div class="demo-hint" style="background: rgba(255,255,255,.12); border-color: rgba(255,255,255,.18); color: #fff; margin-bottom: 0;">
                    <strong>Tài khoản demo:</strong> admin01 / Admin@1234 &nbsp;·&nbsp; author01 / Pass@1111
                </div>
            </div>
        </aside>

        <div class="login-card">
            <div class="login-hero">
                <div class="login-hero__icon">🔐</div>
                <h1>Đăng nhập hệ thống</h1>
                <p>Điền thông tin để tiếp tục vào trang quản trị TTC News.</p>
            </div>

            <div class="login-body">
                <c:if test="${not empty error}">
                    <div class="alert alert-error">
                        <strong>Không thể đăng nhập:</strong> <span>${error}</span>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="form-group" style="margin-bottom: 18px;">
                        <label for="idAuthor">Tài khoản</label>
                        <input id="idAuthor" type="text" name="idAuthor" value="${idAuthor}"
                               placeholder="Nhập mã tác giả" autocomplete="username" required>
                    </div>

                    <div class="form-group" style="margin-bottom: 10px;">
                        <label for="passwordInput">Mật khẩu</label>
                        <div style="position: relative;">
                            <input id="passwordInput" type="password" name="password"
                                   placeholder="Nhập mật khẩu" autocomplete="current-password" required
                                   style="padding-right: 48px;">
                            <button type="button" onclick="togglePassword()"
                                    style="position:absolute; right: 10px; top: 50%; transform: translateY(-50%); border:none; background:transparent; cursor:pointer; font-size:1rem; color:#64748b;">
                                👁️
                            </button>
                        </div>
                    </div>

                    <div class="btn-group" style="margin-top: 18px;">
                        <button type="submit" class="btn btn-primary" style="width: 100%;">Đăng nhập</button>
                    </div>
                </form>
                
				<c:if test="${not empty sessionScope.message}">
				    <div class="alert">
				        <strong>Thành công:</strong> <span>${sessionScope.message}</span>
				    </div>
				    <c:remove var="message" scope="session"/>
				</c:if>

                <div class="notice" style="margin-top: 18px; text-align: center;">
				    Chưa có tài khoản thành viên? 
				    <a href="${pageContext.request.contextPath}/register" style="color: var(--primary); font-weight: 800; text-decoration: underline;">Đăng ký tại đây</a>
				</div>
            </div>
        </div>
    </div>
</div>

<script>
    function togglePassword() {
        const input = document.getElementById('passwordInput');
        input.type = (input.type === 'password') ? 'text' : 'password';
    }
</script>
</body>
</html>
