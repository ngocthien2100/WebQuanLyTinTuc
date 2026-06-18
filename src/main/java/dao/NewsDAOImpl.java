package dao;

import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.LinkedHashMap;

import entity.News;
import utils.Jdbc;

public class NewsDAOImpl implements NewsDAO {

    @Override
    public List<News> findAll() {
        List<News> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spNews_SelectAll()}");
            while (rs.next()) {
                list.add(mapRow(rs));
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public News findById(int id) {
        News n = null;
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spNews_SelectById(?)}", id);
            if (rs.next()) {
                n = mapRow(rs);
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return n;
    }
    
    @Override
    public List<News> findByAuthor(String idAuthor) {
        List<News> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQuery(
                "SELECT * FROM News WHERE Id_Author = ? ORDER BY PostedDate DESC",
                idAuthor
            );
            while (rs.next()) {
                list.add(mapRow(rs));
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public void create(News news) {
        try {
            Jdbc.executeUpdateCallable("{CALL spNews_Insert(?, ?, ?, ?, ?, ?, ?, ?)}",
                    news.getTitle(),
                    news.getContent(),
                    news.getImage(),
                    news.getPostedDate(),
                    news.getViewCount(),
                    news.isHome(),
                    news.getIdAuthor(),
                    news.getCategoryId());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void update(News news) {
        try {
            Jdbc.executeUpdateCallable("{CALL spNews_Update(?, ?, ?, ?, ?, ?, ?, ?, ?)}",
                    news.getId(),
                    news.getTitle(),
                    news.getContent(),
                    news.getImage(),
                    news.getPostedDate(),
                    news.getViewCount(),
                    news.isHome(),
                    news.getIdAuthor(),
                    news.getCategoryId());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteById(int id) {
        try {
            Jdbc.executeUpdateCallable("{CALL spNews_DeleteById(?)}", id);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<News> findByCategoryId(int categoryId) {
        List<News> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spNews_SelectByCategoryId(?)}", categoryId);
            while (rs.next()) {
                list.add(mapRow(rs));
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<News> findHomeNews() {
        List<News> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spNews_SelectHome()}");
            while (rs.next()) {
                list.add(mapRow(rs));
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<News> findTopView(int limit) {
        List<News> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spNews_SelectTopView(?)}", limit);
            while (rs.next()) {
                list.add(mapRow(rs));
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<News> findNewest(int limit) {
        List<News> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spNews_SelectNewest(?)}", limit);
            while (rs.next()) {
                list.add(mapRow(rs));
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<News> findRelated(int id, int categoryId, int limit) {
        List<News> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spNews_SelectRelated(?, ?, ?)}", id, categoryId, limit);
            while (rs.next()) {
                list.add(mapRow(rs));
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public void incrementViewCount(int id) {
        try {
            Jdbc.executeUpdateCallable("{CALL spNews_IncrementViewCount(?)}", id);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<News> searchNews(String keyword) {
        List<News> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spNews_Search(?)}", keyword);
            while (rs.next()) {
                list.add(mapRow(rs));
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private News mapRow(ResultSet rs) throws Exception {
        News n = new News();
        n.setId(rs.getInt("Id"));
        n.setTitle(rs.getString("Title"));
        n.setContent(rs.getString("Content"));
        n.setImage(rs.getString("Image"));
        n.setPostedDate(rs.getTimestamp("PostedDate"));
        n.setViewCount(rs.getInt("ViewCount"));
        n.setHome(rs.getBoolean("Home"));
        n.setIdAuthor(rs.getString("Id_Author"));
        n.setCategoryId(rs.getInt("CategoryId"));
        return n;
    }
    
    @Override
    public Map<String, Integer> getNewsCountByCategory() {
        Map<String, Integer> map = new LinkedHashMap<>();
        // Câu SQL đếm số lượng tin tức group theo tên danh mục
        String sql = "SELECT c.Name, COUNT(n.Id) AS Total FROM Categories c LEFT JOIN News n ON c.Id = n.CategoryId GROUP BY c.Name";
        try {
            java.sql.Connection conn = utils.Jdbc.getConnection();
            java.sql.PreparedStatement stmt = conn.prepareStatement(sql);
            java.sql.ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                map.put(rs.getString("Name"), rs.getInt("Total"));
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return map;
    }
}