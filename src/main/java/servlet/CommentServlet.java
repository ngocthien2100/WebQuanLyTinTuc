package servlet;

import entity.Comment;
import utils.Jdbc;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/comment/add")
public class CommentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        
        int newsId = Integer.parseInt(req.getParameter("newsId"));
        String guestName = req.getParameter("guestName");
        String content = req.getParameter("content");
        
        // Thêm thẳng vào Database (Làm nhanh, không cần nhét qua DAO cho dài dòng)
        String sql = "INSERT INTO Comments (NewsId, GuestName, Content) VALUES (?, ?, ?)";
        try (Connection conn = Jdbc.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, newsId);
            stmt.setString(2, guestName);
            stmt.setString(3, content);
            stmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        // Đăng xong thì load lại đúng cái trang tin tức đó
        resp.sendRedirect(req.getContextPath() + "/detail?id=" + newsId);
    }
}