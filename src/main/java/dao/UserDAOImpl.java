package dao;

import entity.User;
import utils.Jdbc;

import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class UserDAOImpl implements UserDAO {

    @Override
    public List<User> findAll() {
        List<User> list = new ArrayList<>();
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spUser_SelectAll()}");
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
    public User findById(String id) {
        User u = null;
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spUser_SelectById(?)}", id);
            if (rs.next()) {
                u = mapRow(rs);
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return u;
    }

    @Override
    public void create(User user) {
        try {
            Jdbc.executeUpdateCallable("{CALL spUser_Insert(?, ?, ?, ?, ?, ?, ?, ?)}",
                    user.getIdAuthor(),
                    user.getPassword(),
                    user.getFullname(),
                    user.getBirthday(),
                    user.isGender(),
                    user.getMobile(),
                    user.getEmail(),
                    user.isRole());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void update(User user) {
        try {
            Jdbc.executeUpdateCallable("{CALL spUser_Update(?, ?, ?, ?, ?, ?, ?, ?)}",
                    user.getIdAuthor(),
                    user.getPassword(),
                    user.getFullname(),
                    user.getBirthday(),
                    user.isGender(),
                    user.getMobile(),
                    user.getEmail(),
                    user.isRole());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteById(String id) {
        try {
            Jdbc.executeUpdateCallable("{CALL spUser_DeleteById(?)}", id);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public User login(String idAuthor, String password) {
        User u = null;
        try {
            ResultSet rs = Jdbc.executeQueryCallable("{CALL spUser_Login(?, ?)}", idAuthor, password);
            if (rs.next()) {
                u = mapRow(rs);
            }
            rs.getStatement().getConnection().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return u;
    }

    private User mapRow(ResultSet rs) throws Exception {
        User u = new User();
        u.setIdAuthor(rs.getString("Id_Author"));
        u.setPassword(rs.getString("Password"));
        u.setFullname(rs.getString("Fullname"));
        u.setBirthday(rs.getDate("Birthday"));
        u.setGender(rs.getBoolean("Gender"));
        u.setMobile(rs.getString("Mobile"));
        u.setEmail(rs.getString("Email"));
        u.setRole(rs.getBoolean("Role"));
        return u;
    }
}