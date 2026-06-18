package servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import dao.NewsDAO;
import dao.NewsDAOImpl;
import entity.News;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/detail")
public class NewsDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));

            NewsDAO newsDao = new NewsDAOImpl();
            News news = newsDao.findById(id);
            if (news == null) {
                resp.sendError(404, "Không tìm thấy bài viết");
                return;
            }

            newsDao.incrementViewCount(id);
            List<News> related = newsDao.findRelated(id, news.getCategoryId(), 5);

            // Gọi hàm cập nhật cookie lịch sử xem tin
            addRecentCookie(req, resp, id);

            req.setAttribute("news", news);
            req.setAttribute("relatedNews", related);
            java.util.List<entity.Comment> listCmt = new java.util.ArrayList<>();
            String sqlCmt = "SELECT * FROM Comments WHERE NewsId = ? ORDER BY CreatedDate DESC";
            try (java.sql.Connection conn = utils.Jdbc.getConnection();
                 java.sql.PreparedStatement stmt = conn.prepareStatement(sqlCmt)) {
                stmt.setInt(1, id); // id của bài viết
                java.sql.ResultSet rs = stmt.executeQuery();
                while(rs.next()){
                    entity.Comment c = new entity.Comment();
                    c.setId(rs.getInt("Id"));
                    c.setGuestName(rs.getString("GuestName"));
                    c.setContent(rs.getString("Content"));
                    c.setCreatedDate(rs.getTimestamp("CreatedDate"));
                    listCmt.add(c);
                }
            } catch (Exception e) {}
            req.setAttribute("comments", listCmt);
            
            req.getRequestDispatcher("/views/reader/detail.jsp").forward(req, resp);
            
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(500, e.getMessage());
        }
    }

    private void addRecentCookie(HttpServletRequest req, HttpServletResponse resp, int id) {
        try {
            Cookie[] cookies = req.getCookies();
            String history = "";

            if (cookies != null) {
                for (Cookie c : cookies) {
                    if ("recentNews".equals(c.getName())) {
                        // 🛡️ BẢO VỆ 1: Giải mã (Decode) cookie khi lấy lên
                        history = java.net.URLDecoder.decode(c.getValue(), "UTF-8");
                        break;
                    }
                }
            }

            String currentIdStr = String.valueOf(id);
            List<String> list = new ArrayList<>();

            if (!history.isEmpty()) {
                String[] parts = history.split(",");
                for (String part : parts) {
                    if (part != null && !part.isBlank()) {
                        list.add(part.trim());
                    }
                }
            }

            // Xóa ID nếu đã tồn tại để cập nhật lại vị trí lên đầu trang
            if (list.contains(currentIdStr)) {
                list.remove(currentIdStr);
            }

            list.add(0, currentIdStr); // Luôn thêm vào vị trí đầu tiên

            while (list.size() > 5) { // Giới hạn 5 bài
                list.remove(list.size() - 1);
            }

            String newHistory = String.join(",", list);

            // 🛡️ BẢO VỆ 2: Mã hóa (Encode) dấu phẩy thành %2C để vượt qua bộ lọc khắt khe của Tomcat
            String encodedHistory = java.net.URLEncoder.encode(newHistory, "UTF-8");
            Cookie cookie = new Cookie("recentNews", encodedHistory);
            
            // 🛡️ BẢO VỆ 3: Ép Cookie chỉ hoạt động trong phạm vi Project này, tránh lây chéo dự án khác
            String contextPath = req.getContextPath();
            cookie.setPath(contextPath.isEmpty() ? "/" : contextPath); 
            
            cookie.setMaxAge(7 * 24 * 60 * 60); // 7 ngày
            resp.addCookie(cookie);
            
        } catch (Exception e) {
            System.err.println("❌ Lỗi xử lý Cookie xem gần đây: " + e.getMessage());
            e.printStackTrace();
        }
    }
}