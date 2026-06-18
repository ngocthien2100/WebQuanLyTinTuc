package dao;

import java.util.List;

import entity.News;

public interface NewsDAO {
    List<News> findAll();
    News findById(int id);
    void create(News news);
    void update(News news);
    void deleteById(int id);

    List<News> findByCategoryId(int categoryId);
    List<News> findHomeNews();
    List<News> findTopView(int limit);
    List<News> findNewest(int limit);
    List<News> findRelated(int id, int categoryId, int limit);
    void incrementViewCount(int id);

    List<News> findByAuthor(String idAuthor);
    List<News> searchNews(String keyword);
    java.util.Map<String, Integer> getNewsCountByCategory();
}