package servlet;

import dao.CategoryDAO;
import dao.CategoryDAOImpl;
import dao.NewsDAO;
import dao.NewsDAOImpl;
import entity.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/category-news")
public class NewsByCategoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int categoryId = Integer.parseInt(req.getParameter("id"));

            NewsDAO newsDao = new NewsDAOImpl();
            CategoryDAO categoryDao = new CategoryDAOImpl();

            Category category = categoryDao.findById(categoryId);

            req.setAttribute("category", category);
            req.setAttribute("newsList", newsDao.findByCategoryId(categoryId));
            req.getRequestDispatcher("/views/reader/category-news.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(500, e.getMessage());
        }
    }
}