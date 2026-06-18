package servlet;

import dao.NewsDAO;
import dao.NewsDAOImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Map;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        NewsDAO dao = new NewsDAOImpl();
        Map<String, Integer> statMap = dao.getNewsCountByCategory();
        
        // Chuyển dữ liệu Map thành chuỗi để nạp vào JavaScript (Chart.js)
        StringBuilder labels = new StringBuilder();
        StringBuilder data = new StringBuilder();
        
        for (Map.Entry<String, Integer> entry : statMap.entrySet()) {
            labels.append("'").append(entry.getKey()).append("',");
            data.append(entry.getValue()).append(",");
        }
        
        req.setAttribute("chartLabels", labels.toString());
        req.setAttribute("chartData", data.toString());
        
        req.getRequestDispatcher("/views/dashboard/dashboard.jsp").forward(req, resp);
    }
}