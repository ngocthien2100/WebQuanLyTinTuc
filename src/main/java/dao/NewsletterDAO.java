package dao;

import java.util.List;
import entity.Newsletter;

public interface NewsletterDAO {
    List<Newsletter> findAll();
    Newsletter findByEmail(String email);
    void create(Newsletter newsletter);
    void update(Newsletter newsletter);
    void deleteByEmail(String email);
    
    List<Newsletter> findActiveSubscribers();
}