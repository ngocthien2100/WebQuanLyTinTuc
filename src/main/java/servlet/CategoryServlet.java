package servlet;

import java.io.IOException;
import java.util.List;

import dao.CategoryDAO;
import dao.CategoryDAOImpl;
import entity.Category;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet({
        "/category/index",
        "/category/edit/*",
        "/category/create",
        "/category/update",
        "/category/delete",
        "/category/reset"
})
public class CategoryServlet extends HttpServlet {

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

        // Kiểm tra đăng nhập và quyền Admin
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loginUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        User loginUser = (User) session.getAttribute("loginUser");
        if (!loginUser.isRole()) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập trang quản lý danh mục.");
            return;
        }

        try {
            CategoryDAO dao = new CategoryDAOImpl();
            String path = req.getServletPath();
            Category form = new Category();

            if (path.contains("edit")) {
                String pathInfo = req.getPathInfo();
                if (pathInfo != null && pathInfo.length() > 1) {
                    int id = Integer.parseInt(pathInfo.substring(1));
                    Category found = dao.findById(id);
                    if (found != null) {
                        form = found;
                    }
                }
            } else if (path.contains("create")) {
                form = buildFromRequest(req);
                dao.create(form);
                form = new Category();
            } else if (path.contains("update")) {
                form = buildFromRequest(req);
                dao.update(form);
            } else if (path.contains("delete")) {
                int id = Integer.parseInt(req.getParameter("categoryId"));
                dao.deleteById(id);
                form = new Category();
            }

            req.setAttribute("item", form);
            List<Category> list = dao.findAll();
            req.setAttribute("list", list);
            req.getRequestDispatcher("/views/category/category.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi: " + e.getMessage());
        }
    }

    private Category buildFromRequest(HttpServletRequest req) {
        Category c = new Category();
        String idStr = req.getParameter("categoryId");
        if (idStr != null && !idStr.isEmpty()) {
            c.setCategoryId(Integer.parseInt(idStr));
        }
        c.setName(req.getParameter("name"));
        return c;
    }
}