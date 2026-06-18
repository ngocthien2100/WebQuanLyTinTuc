package dao;

import java.util.List;
import entity.Category;

public interface CategoryDAO {
    List<Category> findAll();
    Category findById(int id);
    void create(Category category);
    void update(Category category);
    void deleteById(int id);
}