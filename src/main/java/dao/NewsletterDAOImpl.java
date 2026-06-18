package dao;

import entity.Newsletter;
import utils.Jdbc;

import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class NewsletterDAOImpl implements NewsletterDAO {

    @Override
    public List<Newsletter> findAll() {
        List<Newsletter> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spNewsletter_SelectAll()}");
            while (rs.next()) {
                Newsletter n = new Newsletter();
                n.setEmail(rs.getString("Email"));
                n.setEnabled(rs.getBoolean("Enabled"));
                list.add(n);
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public Newsletter findByEmail(String email) {
        Newsletter n = null;
        try {
            ResultSet rs = Jdbc.executeQuery("SELECT * FROM Newsletters WHERE Email = ?", email);
            if (rs.next()) {
                n = new Newsletter(rs.getString("Email"), rs.getBoolean("Enabled"));
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return n;
    }

    @Override
    public void create(Newsletter newsletter) {
        try {
            Jdbc.executeUpdateCallable("{CALL spNewsletter_Insert(?, ?)}",
                    newsletter.getEmail(), newsletter.isEnabled());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void update(Newsletter newsletter) {
        try {
            Jdbc.executeUpdateCallable("{CALL spNewsletter_Update(?, ?)}",
                    newsletter.getEmail(), newsletter.isEnabled());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteByEmail(String email) {
        try {
            Jdbc.executeUpdateCallable("{CALL spNewsletter_DeleteByEmail(?)}", email);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    @Override
    public List<Newsletter> findActiveSubscribers() {
        List<Newsletter> list = new ArrayList<>();
        try {
            // Thực thi câu lệnh SQL chỉ lấy độc giả đang kích hoạt nhận tin
            ResultSet rs = Jdbc.executeQuery("SELECT * FROM Newsletters WHERE Enabled = 1");
            while (rs.next()) {
                Newsletter n = new Newsletter();
                n.setEmail(rs.getString("Email"));
                n.setEnabled(rs.getBoolean("Enabled"));
                list.add(n);
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}