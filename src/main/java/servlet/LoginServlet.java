package servlet;

import java.io.IOException;

import dao.UserDAO;
import dao.UserDAOImpl;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet({"/login", "/logout"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();

        if ("/logout".equals(path)) {
            HttpSession session = req.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        req.getRequestDispatcher("/views/login/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String idAuthor = req.getParameter("idAuthor");
        String password = req.getParameter("password");

        if (idAuthor == null || idAuthor.isBlank() || password == null || password.isBlank()) {
            req.setAttribute("error", "Vui lòng nhập đầy đủ tài khoản và mật khẩu.");
            req.getRequestDispatcher("/views/login/login.jsp").forward(req, resp);
            return;
        }

        UserDAO dao = new UserDAOImpl();
        User user = dao.login(idAuthor.trim(), password.trim());

        if (user == null) {
            req.setAttribute("error", "Tài khoản hoặc mật khẩu không đúng.");
            req.setAttribute("idAuthor", idAuthor);
            req.getRequestDispatcher("/views/login/login.jsp").forward(req, resp);
            return;
        }

        HttpSession session = req.getSession(true);
        session.setAttribute("loginUser", user);
        session.setMaxInactiveInterval(30 * 60);

        if (user.isRole()) {
            resp.sendRedirect(req.getContextPath() + "/news/index");
        } else {
            resp.sendRedirect(req.getContextPath() + "/news/index");
        }
    }
}