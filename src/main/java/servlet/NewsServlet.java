package servlet;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import dao.CategoryDAO;
import dao.CategoryDAOImpl;
import dao.NewsDAO;
import dao.NewsDAOImpl;
import dao.NewsletterDAO;
import dao.NewsletterDAOImpl;
import dao.UserDAO;
import dao.UserDAOImpl;
import entity.News;
import entity.Newsletter;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet({
        "/news/index",
        "/news/edit/*",
        "/news/create",
        "/news/update",
        "/news/delete",
        "/news/reset"
})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 10 * 1024 * 1024,
        maxRequestSize = 15 * 1024 * 1024
)
public class NewsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final String UPLOAD_DIR = "uploads/news";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        processRequest(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        processRequest(req, resp);
    }

    private void processRequest(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loginUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            NewsDAO newsDao = new NewsDAOImpl();
            UserDAO userDao = new UserDAOImpl();
            CategoryDAO categoryDao = new CategoryDAOImpl();

            User loginUser = (User) session.getAttribute("loginUser");
            String path = req.getServletPath();
            News form = new News();

            if (path.contains("edit")) {
                String pathInfo = req.getPathInfo();
                if (pathInfo != null && pathInfo.length() > 1) {
                    int id = Integer.parseInt(pathInfo.substring(1));
                    News found = newsDao.findById(id);

                    if (found != null) {
                        // ❌ Nếu là tác giả và bài không phải của mình → chặn
                        if (!loginUser.isRole() && !found.getIdAuthor().equals(loginUser.getIdAuthor())) {
                            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền sửa bài này.");
                            return;
                        }
                        form = found;
                    }
                }

            } else if (path.contains("create")) {
                form = buildFromRequest(req);

                // ✨ Nếu là tác giả/phóng viên → ép idAuthor = người đang đăng nhập
                if (!loginUser.isRole()) {
                    form.setIdAuthor(loginUser.getIdAuthor());
                }

                // 1. Thêm tin tức vào database
                newsDao.create(form);
                
                // 2. 🔥 KHẮC PHỤC LỖI ID = 0: Lấy bài viết mới nhất vừa được thêm từ CSDL ra để có ID chuẩn
                List<News> newestList = newsDao.findNewest(1);
                if (newestList != null && !newestList.isEmpty()) {
                    News newlyCreatedNews = newestList.get(0);
                    // 3. 🔥 Tiến hành gửi email thông báo với ID bài viết chính xác
                    sendNotificationEmail(newlyCreatedNews, req);
                }
                
                form = new News();

            } else if (path.contains("update")) {
                form = buildFromRequest(req);

                // ❌ Nếu là tác giả và sửa bài không phải của mình
                if (!loginUser.isRole() && !form.getIdAuthor().equals(loginUser.getIdAuthor())) {
                    resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền sửa bài này.");
                    return;
                }

                newsDao.update(form);

            } else if (path.contains("delete")) {
                int id = Integer.parseInt(req.getParameter("id"));
                News found = newsDao.findById(id);

                if (found != null) {
                    if (!loginUser.isRole() && !found.getIdAuthor().equals(loginUser.getIdAuthor())) {
                        resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền xóa bài này.");
                        return;
                    }
                    newsDao.deleteById(id);
                }
                form = new News();
            }

            // ✅ Nếu admin (role = true) → xem tất cả, nếu tác giả (role = false) → chỉ xem bài của mình
            if (loginUser.isRole()) {
                req.setAttribute("list", newsDao.findAll());
            } else {
                req.setAttribute("list", newsDao.findByAuthor(loginUser.getIdAuthor()));
            }

            req.setAttribute("item", form);
            req.setAttribute("userList", userDao.findAll());
            req.setAttribute("categories", categoryDao.findAll());
            req.setAttribute("loginUser", loginUser);

            req.getRequestDispatcher("/views/news/news.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi: " + e.getMessage());
        }
    }

    private News buildFromRequest(HttpServletRequest req) throws Exception {
        News n = new News();

        String idStr = req.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            n.setId(Integer.parseInt(idStr.trim()));
        }

        n.setTitle(req.getParameter("title"));
        n.setContent(req.getParameter("content"));

        Part filePart = req.getPart("imageFile");
        String uploadedFileName = handleUpload(filePart);

        if (uploadedFileName != null && !uploadedFileName.isEmpty()) {
            n.setImage(uploadedFileName);
        } else {
            n.setImage(req.getParameter("imageOld"));
        }

        String dateStr = req.getParameter("postedDate");
        if (dateStr != null && !dateStr.isEmpty()) {
            n.setPostedDate(Timestamp.valueOf(dateStr.replace("T", " ") + ":00"));
        } else {
            n.setPostedDate(Timestamp.valueOf(LocalDateTime.now()));
        }

        String vcStr = req.getParameter("viewCount");
        n.setViewCount(vcStr != null && !vcStr.isEmpty() ? Integer.parseInt(vcStr) : 0);

        String homeStr = req.getParameter("home");
        n.setHome("on".equals(homeStr) || "true".equals(homeStr) || "1".equals(homeStr));

        n.setIdAuthor(req.getParameter("idAuthor"));

        String catStr = req.getParameter("categoryId");
        n.setCategoryId(catStr != null && !catStr.isEmpty() ? Integer.parseInt(catStr) : 0);

        return n;
    }

    private String handleUpload(Part filePart) {
        if (filePart == null) return null;

        String originalName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        if (originalName == null || originalName.isEmpty()) return null;

        try {
            String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            String savedName = System.currentTimeMillis() + "_" + originalName;
            String filePath = uploadPath + File.separator + savedName;

            try (InputStream input = filePart.getInputStream()) {
                Files.copy(input, Paths.get(filePath));
            }
            return savedName;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // 📬 HÀM TIỆN ÍCH GỬI MAIL TỰ ĐỘNG KHI CÓ TIN MỚI (ĐÃ ĐƯỢC TỐI ƯU GIAO DIỆN)
    private void sendNotificationEmail(News news, HttpServletRequest request) {
        try {
            NewsletterDAO letterDao = new NewsletterDAOImpl();
            List<Newsletter> subscribers = letterDao.findAll();
            
            if (subscribers == null || subscribers.isEmpty()) return;

            String contextPath = request.getContextPath();
            String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + contextPath;
            String detailLink = basePath + "/detail?id=" + news.getId(); // Link bài viết gốc

            String summaryContent = news.getContent();
            if (summaryContent != null && summaryContent.length() > 200) {
                summaryContent = summaryContent.substring(0, 200) + "...";
            }

            // Giao diện Email HTML được bổ sung thêm phần Text Link cho môi trường Local
            String emailHtml = "<div style='font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; border: 1px solid #e2e8f0; border-radius: 8px; padding: 25px; color: #334155; line-height: 1.6;'>"
                    + "<div style='text-align: center; margin-bottom: 20px;'>"
                    + "  <span style='background: #dc2626; color: #ffffff; padding: 4px 10px; font-size: 11px; font-weight: bold; border-radius: 4px; letter-spacing: 1px;'>BẢN TIN TIÊU ĐIỂM MỚI</span>"
                    + "</div>"
                    + "<h2 style='color: #1e3a8a; margin-top: 5px; margin-bottom: 15px; font-size: 20px; line-height: 1.4;'>" + news.getTitle() + "</h2>"
                    + "<p style='color: #64748b; font-size: 13px; margin-bottom: 15px;'>📅 Đăng tải lúc: " + new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(news.getPostedDate()) + "</p>"
                    + "<hr style='border: 0; border-top: 1px solid #f1f5f9; margin: 15px 0;'/>"
                    + "<p style='font-size: 15px; color: #475569;'>Xin chào độc giả, chuyên trang tin tức <strong>TTC News</strong> vừa cập nhật một bài báo mới nổi bật gửi đến bạn:</p>"
                    + "<div style='background: #f8fafc; border-left: 4px solid #2563eb; padding: 15px; margin: 20px 0; border-radius: 4px; font-style: italic; color: #1e293b;'>"
                    + "  " + summaryContent
                    + "</div>"
                    + "<div style='text-align: center; margin: 30px 0 10px 0;'>"
                    + "  <a href='" + detailLink + "' style='display: inline-block; padding: 12px 28px; background: #2563eb; color: #ffffff; text-decoration: none; font-weight: bold; border-radius: 6px; box-shadow: 0 4px 6px -1px rgba(37,99,235,0.2);'>👉 ĐỌC BÀI VIẾT CHI TIẾT</a>"
                    + "</div>"
                    
                    // ĐOẠN CODE THÊM MỚI: Hiển thị link thô để Copy/Paste khi test ở Local
                    + "<div style='text-align: center; margin-bottom: 30px;'>"
                    + "  <p style='font-size: 13px; color: #ef4444; margin: 0;'><em>(Mẹo: Vì web chạy Local, nếu nút trên không bấm được, bạn hãy copy link dưới đây dán vào trình duyệt)</em></p>"
                    + "  <p style='font-size: 14px; margin-top: 5px; word-break: break-all; color: #2563eb; background: #f1f5f9; padding: 10px; border-radius: 4px; border: 1px dashed #cbd5e1; display: inline-block;'><strong>" + detailLink + "</strong></p>"
                    + "</div>"
                    
                    + "<hr style='border: 0; border-top: 1px solid #e2e8f0; margin: 20px 0;'/>"
                    + "<p style='font-size: 11px; color: #94a3b8; text-align: center; margin: 0;'>Thư điện tử này được gửi tự động từ hệ thống đăng ký bản tin của TTC News. Vui lòng không trả lời thư này.</p>"
                    + "</div>";

            // Vòng lặp kiểm tra trạng thái kích hoạt và đẩy vào Thread Pool gửi ngầm
            for (Newsletter sub : subscribers) {
                if (sub.isEnabled()) {
                    MailServlet.sendEmailAsync(sub.getEmail(), "📰 [TTC News] Bản tin mới: " + news.getTitle(), emailHtml);
                }
            }
        } catch (Exception e) {
            System.err.println("❌ Lỗi khi xử lý vòng lặp gửi email thông báo: " + e.getMessage());
            e.printStackTrace();
        }
    }
}