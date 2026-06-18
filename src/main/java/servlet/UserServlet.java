package servlet;

import dao.UserDAO;
import dao.UserDAOImpl;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet({
        "/user/index",
        "/user/edit/*",
        "/user/create",
        "/user/update",
        "/user/delete",
        "/user/reset"
})
public class UserServlet extends HttpServlet {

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

        User loginUser = (User) session.getAttribute("loginUser");
        if (!loginUser.isRole()) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập trang này.");
            return;
        }

        try {
            UserDAO dao = new UserDAOImpl();
            String path = req.getServletPath();
            User form = new User();

            if (path.contains("edit")) {
                String pathInfo = req.getPathInfo();
                if (pathInfo != null && pathInfo.length() > 1) {
                    String id = pathInfo.substring(1);
                    User found = dao.findById(id);
                    if (found != null) {
                        form = found;
                    }
                }
            } else if (path.contains("create")) {
                form = buildFromRequest(req);
                dao.create(form);
                form = new User();
            } else if (path.contains("update")) {
                form = buildFromRequest(req);
                dao.update(form);
            } else if (path.contains("delete")) {
                dao.deleteById(req.getParameter("idAuthor"));
                form = new User();
            }

            List<User> list = dao.findAll();
            req.setAttribute("item", form);
            req.setAttribute("list", list);
            req.getRequestDispatcher("/views/user/user.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi: " + e.getMessage());
        }
    }

    private User buildFromRequest(HttpServletRequest req) {
        User u = new User();
        u.setIdAuthor(req.getParameter("idAuthor"));
        u.setPassword(req.getParameter("password"));
        u.setFullname(req.getParameter("fullname"));

        String bd = req.getParameter("birthday");
        if (bd != null && !bd.isEmpty()) {
            u.setBirthday(Date.valueOf(bd));
        }

        String genderStr = req.getParameter("gender");
        u.setGender("1".equals(genderStr) || "true".equals(genderStr));

        u.setMobile(req.getParameter("mobile"));
        u.setEmail(req.getParameter("email"));

        String roleStr = req.getParameter("role");
        u.setRole("1".equals(roleStr) || "true".equals(roleStr));

        return u;
    }
}