package servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import dao.CategoryDAO;
import dao.CategoryDAOImpl;
import dao.NewsDAO;
import dao.NewsDAOImpl;
import entity.News;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            NewsDAO newsDao = new NewsDAOImpl();
            CategoryDAO categoryDao = new CategoryDAOImpl();

            // ✅ Nạp danh mục loại tin từ CategoryDAO lên Menu (Sửa lỗi mất danh mục)
            req.setAttribute("categories", categoryDao.findAll());
            
            // Nạp các danh sách tin tức khác cho trang chủ
            req.setAttribute("homeNews", newsDao.findHomeNews());
            req.setAttribute("topView", newsDao.findTopView(5));
            req.setAttribute("newest", newsDao.findNewest(5));
            
         // 🕒 XỬ LÝ ĐỌC COOKIE "LỊCH SỬ ĐỌC TIN" (Tối đa 5 bài)
            List<News> historyNewsList = new ArrayList<>();
            Cookie[] cookies = req.getCookies();
            String historyIds = "";

            if (cookies != null) {
                for (Cookie c : cookies) {
                    if ("recentNews".equals(c.getName())) {
                        // 🛡️ Giải mã lại chuỗi Cookie đã được mã hóa từ Detail trang
                        historyIds = java.net.URLDecoder.decode(c.getValue(), "UTF-8");
                        break;
                    }
                }
            }

            if (historyIds != null && !historyIds.isEmpty()) {
                String[] ids = historyIds.split(",");
                for (String idStr : ids) {
                    if (idStr != null && !idStr.isBlank()) {
                        try {
                            int newsId = Integer.parseInt(idStr.trim());
                            News historicalNews = newsDao.findById(newsId);
                            // Đảm bảo bài viết vẫn còn tồn tại trong DB thì mới hiển thị
                            if (historicalNews != null) {
                                historyNewsList.add(historicalNews);
                            }
                        } catch (NumberFormatException e) {
                            System.err.println("Bỏ qua ID lỗi trong lịch sử: " + idStr);
                        }
                    }
                }
            }

            req.setAttribute("historyNews", historyNewsList);

            req.getRequestDispatcher("/views/reader/home.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(500, e.getMessage());
        }
    }
}