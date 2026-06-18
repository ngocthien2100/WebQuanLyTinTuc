package dao;

import entity.Category;
import utils.Jdbc;

import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAOImpl implements CategoryDAO {

    @Override
    public List<Category> findAll() {
        List<Category> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spCategory_SelectAll()}");
            while (rs.next()) {
                Category c = new Category();
                c.setCategoryId(rs.getInt("CategoryId"));
                c.setName(rs.getString("Name"));
                list.add(c);
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public Category findById(int id) {
        Category c = null;
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spCategory_SelectById(?)}", id);
            if (rs.next()) {
                c = new Category();
                c.setCategoryId(rs.getInt("CategoryId"));
                c.setName(rs.getString("Name"));
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return c;
    }

    @Override
    public void create(Category category) {
        try {
            Jdbc.executeUpdateCallable("{CALL spCategory_Insert(?)}", category.getName());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void update(Category category) {
        try {
            Jdbc.executeUpdateCallable("{CALL spCategory_Update(?, ?)}",
                    category.getCategoryId(), category.getName());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteById(int id) {
        try {
            Jdbc.executeUpdateCallable("{CALL spCategory_DeleteById(?)}", id);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}