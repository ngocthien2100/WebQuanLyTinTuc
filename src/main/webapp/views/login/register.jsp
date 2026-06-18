<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản – TTC News</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/app.css">
</head>
<body>
<div class="page-shell login-shell" style="max-width: 1000px;">
    <div class="login-grid" style="grid-template-columns: minmax(0, 0.8fr) minmax(380px, 1.2fr);">
        
        <aside class="login-aside">
            <div class="login-aside__inner">
                <div>
                    <div class="login-aside__brand">
                        <span class="login-aside__brand-icon">✦</span>
                        <span>TTC News</span>
                    </div>
                    <h2>Tham gia cùng đội ngũ sản xuất nội dung tin tức hàng đầu.</h2>
                    <p>Tạo tài khoản cá nhân của bạn để bắt đầu cộng tác viết bài và trải nghiệm không gian làm việc số.</p>
                </div>
                <div class="notice" style="background: rgba(255,255,255,.12); border-color: rgba(255,255,255,.18); color: #fff; margin-bottom: 0;">
                    Lưu ý: Mọi tài khoản đăng ký mới sẽ mặc định ở phân quyền Phóng viên (Author) để chờ phê duyệt.
                </div>
            </div>
        </aside>

        <div class="login-card">
            <div class="login-hero" style="padding: 20px 26px 15px;">
                <div class="login-hero__icon">📝</div>
                <h1>Đăng ký thành viên</h1>
                <p>Vui lòng điền thông tin chính xác để khởi tạo tài khoản.</p>
            </div>

            <div class="login-body" style="padding: 20px 24px;">
                <c:if test="${not empty error}">
                    <div class="alert alert-error">
                        <strong>Lỗi:</strong> <span>${error}</span>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/register" method="post">
                    
                    <div class="form-grid-2" style="margin-bottom: 12px;">
                        <div class="form-group">
                            <label for="idAuthor">Tài khoản (Mã tác giả) <span style="color:var(--danger)">*</span></label>
                            <input id="idAuthor" type="text" name="idAuthor" value="${idAuthor}" placeholder="Ví dụ: author99" required>
                        </div>
                        <div class="form-group">
                            <label for="fullname">Họ và tên <span style="color:var(--danger)">*</span></label>
                            <input id="fullname" type="text" name="fullname" value="${fullname}" placeholder="Nhập tên đầy đủ" required>
                        </div>
                    </div>

                    <div class="form-grid-2" style="margin-bottom: 12px;">
                        <div class="form-group">
                            <label for="password">Mật khẩu <span style="color:var(--danger)">*</span></label>
                            <input id="password" type="password" name="password" placeholder="Nhập mật khẩu" required>
                        </div>
                        <div class="form-group">
                            <label for="confirmPassword">Xác nhận mật khẩu <span style="color:var(--danger)">*</span></label>
                            <input id="confirmPassword" type="password" name="confirmPassword" placeholder="Nhập lại mật khẩu" required>
                        </div>
                    </div>

                    <div class="form-grid-2" style="margin-bottom: 12px;">
                        <div class="form-group">
                            <label for="email">Địa chỉ Email <span style="color:var(--danger)">*</span></label>
                            <input id="email" type="email" name="email" value="${email}" placeholder="name@example.com" required>
                        </div>
                        <div class="form-group">
                            <label for="mobile">Số điện thoại</label>
                            <input id="mobile" type="tel" name="mobile" value="${mobile}" placeholder="Nhập số điện thoại">
                        </div>
                    </div>

                    <div class="form-grid-2" style="margin-bottom: 16px;">
                        <div class="form-group">
                            <label for="birthday">Ngày sinh</label>
                            <input id="birthday" type="date" name="birthday" value="${birthday}">
                        </div>
                        <div class="form-group">
                            <label>Giới tính</label>
                            <div class="radio-group" style="gap: 10px;">
                                <label class="radio-option" style="padding: 10px 14px; flex: 1; justify-content: center;">
                                    <input type="radio" name="gender" value="true" ${gender != 'false' ? 'checked' : ''}> Nam
                                </label>
                                <label class="radio-option" style="padding: 10px 14px; flex: 1; justify-content: center;">
                                    <input type="radio" name="gender" value="false" ${gender == 'false' ? 'checked' : ''}> Nữ
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="btn-group" style="margin-top: 15px;">
                        <button type="submit" class="btn btn-primary" style="width: 100%;">Đăng ký tài khoản</button>
                    </div>
                </form>

                <div class="notice" style="margin-top: 15px; text-align: center; font-size: 0.95rem;">
                    Bạn đã có tài khoản rồi? 
                    <a href="${pageContext.request.contextPath}/login" style="color: var(--primary); font-weight: 800; text-decoration: underline;">Đăng nhập ngay</a>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>