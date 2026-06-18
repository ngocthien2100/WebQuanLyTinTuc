package servlet;

import dao.UserDAO;
import dao.UserDAOImpl;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Hiển thị form đăng ký
        req.getRequestDispatcher("/views/login/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        // Lấy dữ liệu từ form dữ liệu gửi lên
        String idAuthor = req.getParameter("idAuthor");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String fullname = req.getParameter("fullname");
        String birthdayStr = req.getParameter("birthday");
        String genderStr = req.getParameter("gender");
        String mobile = req.getParameter("mobile");
        String email = req.getParameter("email");

        // 1. Kiểm tra dữ liệu bắt buộc không được để trống
        if (idAuthor == null || idAuthor.isBlank() || 
            password == null || password.isBlank() || 
            fullname == null || fullname.isBlank() || 
            email == null || email.isBlank()) {
            
            req.setAttribute("error", "Vui lòng điền đầy đủ các thông tin bắt buộc (*).");
            keepFormValues(req, idAuthor, fullname, birthdayStr, genderStr, mobile, email);
            req.getRequestDispatcher("/views/login/register.jsp").forward(req, resp);
            return;
        }

        // 2. Kiểm tra xác nhận mật khẩu
        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Mật khẩu xác nhận không trùng khớp.");
            keepFormValues(req, idAuthor, fullname, birthdayStr, genderStr, mobile, email);
            req.getRequestDispatcher("/views/login/register.jsp").forward(req, resp);
            return;
        }

        UserDAO dao = new UserDAOImpl();

        // 3. Kiểm tra xem tài khoản (Id_Author) đã tồn tại trong DB chưa
        if (dao.findById(idAuthor.trim()) != null) {
            req.setAttribute("error", "Tên tài khoản (Mã tác giả) này đã tồn tại.");
            keepFormValues(req, idAuthor, fullname, birthdayStr, genderStr, mobile, email);
            req.getRequestDispatcher("/views/login/register.jsp").forward(req, resp);
            return;
        }

        try {
            // 4. Tạo đối tượng và đổ dữ liệu vào entity User
            User newUser = new User();
            newUser.setIdAuthor(idAuthor.trim());
            newUser.setPassword(password.trim());
            newUser.setFullname(fullname.trim());
            
            // Xử lý định dạng ngày sinh
            if (birthdayStr != null && !birthdayStr.isBlank()) {
                newUser.setBirthday(Date.valueOf(birthdayStr));
            } else {
                newUser.setBirthday(null);
            }
            
            // Xử lý giới tính (true: Nam, false: Nữ)
            newUser.setGender("true".equals(genderStr));
            newUser.setMobile(mobile != null ? mobile.trim() : "");
            newUser.setEmail(email.trim());
            newUser.setRole(false); // Mặc định tài khoản tự đăng ký là Phóng viên/Độc giả, không cấp quyền Admin.

            // 5. Lưu vào database thông qua lớp DAO
            dao.create(newUser);

            // Đăng ký thành công -> Chuyển hướng về trang đăng nhập với thông báo thành công
            req.getSession().setAttribute("message", "Đăng ký tài khoản thành công! Hãy đăng nhập.");
            resp.sendRedirect(req.getContextPath() + "/login");

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Đã xảy ra lỗi trong quá trình xử lý database: " + e.getMessage());
            keepFormValues(req, idAuthor, fullname, birthdayStr, genderStr, mobile, email);
            req.getRequestDispatcher("/views/login/register.jsp").forward(req, resp);
        }
    }

    // Hàm bổ trợ giữ lại dữ liệu cũ người dùng đã nhập nếu có lỗi xảy ra (tránh việc phải gõ lại từ đầu)
    private void keepFormValues(HttpServletRequest req, String idAuthor, String fullname, 
                                String birthday, String gender, String mobile, String email) {
        req.setAttribute("idAuthor", idAuthor);
        req.setAttribute("fullname", fullname);
        req.setAttribute("birthday", birthday);
        req.setAttribute("gender", gender);
        req.setAttribute("mobile", mobile);
        req.setAttribute("email", email);
    }
}