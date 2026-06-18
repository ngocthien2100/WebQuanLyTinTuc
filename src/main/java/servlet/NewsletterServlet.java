package servlet;

import dao.NewsletterDAO;
import dao.NewsletterDAOImpl;
import entity.Newsletter;
import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Properties;

@WebServlet({"/newsletter/register", "/newsletter/index", "/newsletter/delete", "/newsletter/update"})
public class NewsletterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // ==================== CẤU HÌNH THÔNG TIN GMAIL GỬI TẠI ĐÂY ====================
    private static final String FROM_EMAIL = "toilaboi414@gmail.com"; 
    private static final String APP_PASSWORD = "vgkb ejpu anns ihew"; // Đảm bảo mật khẩu ứng dụng Google này chính xác
    // ============================================================================

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        try {
            NewsletterDAO dao = new NewsletterDAOImpl();
            String email = req.getParameter("email");

            if (email == null || email.isBlank()) {
                req.setAttribute("message", "Vui lòng nhập email.");
                req.getRequestDispatcher("/views/reader/home.jsp").forward(req, resp);
                return;
            }

            String targetEmail = email.trim();
            Newsletter existing = dao.findByEmail(targetEmail);
            
            if (existing == null) {
                dao.create(new Newsletter(targetEmail, true));
                req.setAttribute("message", "Đăng ký nhận bản tin thành công!");
                
                // 🔥 KÍCH HOẠT GỬI MAIL THÔNG BÁO CHO ĐỘC GIẢ MỚI
                sendWelcomeEmail(targetEmail);
                
            } else {
                existing.setEnabled(true);
                dao.update(existing);
                req.setAttribute("message", "Email đã tồn tại, hệ thống đã kích hoạt lại đăng ký.");
                
                // 🔥 KÍCH HOẠT GỬI MAIL THÔNG BÁO CHO ĐỘC GIẢ QUAY LẠI
                sendWelcomeEmail(targetEmail);
            }

            resp.sendRedirect(req.getContextPath() + "/home");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(500, e.getMessage());
        }
    }

    // 📬 HÀM GỬI MAIL CHẠY NGẦM KHÔNG LÀM ĐƠ GIAO DIỆN
    private void sendWelcomeEmail(String toEmail) {
        new Thread(() -> {
            // Cấu hình SMTP của Gmail
            Properties props = new Properties();
            props.put("mail.smtp.host", "smtp.gmail.com");
            props.put("mail.smtp.port", "587");
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");

            // Tạo Session xác thực
            Session session = Session.getInstance(props, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
                }
            });

            try {
                Message message = new MimeMessage(session);
                message.setFrom(new InternetAddress(FROM_EMAIL, "TRUYỀN THÔNG TTC News"));
                message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
                
                // Tiêu đề Thư
                message.setSubject("✉️ Xác Nhận Đăng Ký Nhận Tin Tức - TTC News");
                
                // Nội dung định dạng HTML đẹp mắt
                String htmlContent = "<div style='font-family: Arial, sans-serif; max-width: 500px; border: 1px solid #e2e8f0; border-radius: 8px; padding: 25px; color: #334155;'>"
                        + "<h2 style='color: #4f46e5; margin-top: 0; text-align: center;'>🎉 Đăng Ký Thành Công!</h2>"
                        + "<p>Chào bạn,</p>"
                        + "<p>Cảm ơn bạn đã quan tâm và đăng ký nhận bản tin tự động từ kênh thông tin <strong>TTC News</strong>.</p>"
                        + "<p>Từ bây giờ, mỗi khi hệ thống có bài báo hoặc tin tức tiêu điểm mới nhất từ các phóng viên, một email tóm tắt kèm link đọc nhanh sẽ gửi ngay tới hộp thư này của bạn.</p>"
                        + "<div style='background: #f8fafc; border: 1px dashed #cbd5e1; padding: 12px; margin: 20px 0; text-align: center; border-radius: 6px;'>"
                        + "Email đăng ký: <strong>" + toEmail + "</strong>"
                        + "</div>"
                        + "<p style='font-size: 13px; color: #64748b;'>Chúc bạn có những trải nghiệm đọc tin tức tuyệt vời tại website của chúng tôi!</p>"
                        + "<hr style='border: 0; border-top: 1px solid #e2e8f0; margin: 20px 0 10px 0;'/>"
                        + "<p style='font-size: 11px; color: #94a3b8; text-align: center; margin: 0;'>Đây là email tự động từ hệ thống bài tập lớn. Vui lòng không phản hồi thư này.</p>"
                        + "</div>";

                message.setContent(htmlContent, "text/html; charset=UTF-8");
                
                // Tiến hành gửi đi
                Transport.send(message);
                System.out.println("✅ [Hệ thống Mail] Đã gửi thư chào mừng thành công tới: " + toEmail);

            } catch (Exception e) {
                System.err.println("❌ [Hệ thống Mail] Lỗi gửi thư chào mừng tới " + toEmail + ": " + e.getMessage());
                e.printStackTrace();
            }
        }).start(); // Chạy ngầm tiến trình gửi để khách không bị đợi lâu trên web
    }
}