package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Properties;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/mail")
public class MailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final ExecutorService emailExecutor = Executors.newFixedThreadPool(5);

    // Cấu hình cố định dùng chung cho toàn hệ thống
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";
    private static final String FROM_EMAIL = "toilaboi414@gmail.com"; // Gmail của bạn
    private static final String APP_PASSWORD = "vgkb ejpu anns ihew"; // Kiểm tra lại chính xác 16 ký tự này nhé

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // Mặc định nếu chạy đường dẫn /mail trực tiếp, hệ thống sẽ tự gửi 1 mail test tới chính bạn
        String toEmail = request.getParameter("to");
        if (toEmail == null || toEmail.isEmpty()) {
            toEmail = FROM_EMAIL; 
        }

        out.println("<html><body style='font-family: Arial; margin: 40px;'>");
        out.println("<h2>🔄 Đang kích hoạt kiểm tra gửi thư tới: " + toEmail + "</h2>");

        try {
            // Gọi hàm gửi mail trực tiếp (không chạy ẩn Thread để dễ bắt lỗi)
            sendEmailSynchronous(toEmail, "🔥 Thử nghiệm MailServlet thành công!", 
                "<h3>Hệ thống Mail của bạn hoàn toàn bình thường!</h3><p>Mật khẩu ứng dụng và cấu hình chuẩn xác.</p>");
            
            out.println("<h3 style='color:green;'>✅ KẾT QUẢ: GỬI MAIL THÀNH CÔNG!</h3>");
            out.println("<p>Kiểm tra ngay hộp thư của <b>" + toEmail + "</b> (Nhớ check cả mục Spam/Thư rác nhé).</p>");
        } catch (Exception e) {
            out.println("<h3 style='color:red;'>❌ KẾT QUẢ: THẤT BẠI!</h3>");
            out.println("<p><b>Lý do lỗi:</b> " + e.getMessage() + "</p>");
            out.println("<pre style='background:#eee; padding:10px;'>");
            e.printStackTrace(out);
            out.println("</pre>");
        }
        out.println("</body></html>");
    }

    // Hàm gửi mail bất đồng bộ sử dụng Thread Pool
    public static void sendEmailAsync(String to, String subject, String htmlContent) {
        emailExecutor.submit(() -> {
            try {
                sendEmailSynchronous(to, subject, htmlContent);
                System.out.println("✅ Email sent to: " + to);
            } catch (Exception e) {
                System.err.println("❌ Failed to send email to " + to + ": " + e.getMessage());
            }
        });
    }

    // Hàm gửi mail dùng chung, định dạng HTML
    public static void sendEmailSynchronous(String to, String subject, String htmlContent) throws Exception {
        Properties props = new Properties();
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", SMTP_PORT);
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
            }
        });

        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(FROM_EMAIL, "TRUYỀN THÔNG TTC News"));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
        message.setSubject(subject);
        message.setContent(htmlContent, "text/html; charset=UTF-8");

        Transport.send(message);
    }
}