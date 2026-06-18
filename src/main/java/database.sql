DROP DATABASE IF EXISTS News;
CREATE DATABASE News CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE News;

-- =========================
-- 1) TABLES
-- =========================

CREATE TABLE Categories (
    CategoryId INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Users (
    Id_Author VARCHAR(50) PRIMARY KEY,
    Password VARCHAR(255) NOT NULL,
    Fullname VARCHAR(255) NOT NULL,
    Birthday DATE NULL,
    Gender BIT NULL,
    Mobile VARCHAR(15) NULL,
    Email VARCHAR(255) NULL,
    Role BIT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE News (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Content LONGTEXT NOT NULL,
    Image VARCHAR(255) NULL,
    PostedDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ViewCount INT NOT NULL DEFAULT 0,
    Home BIT NOT NULL DEFAULT 0,
    Id_Author VARCHAR(50) NOT NULL,
    CategoryId INT NOT NULL,
    CONSTRAINT fk_news_users
        FOREIGN KEY (Id_Author) REFERENCES Users(Id_Author)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_news_categories
        FOREIGN KEY (CategoryId) REFERENCES Categories(CategoryId)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Newsletters (
    Email VARCHAR(255) PRIMARY KEY,
    Enabled BIT NOT NULL DEFAULT 1
) ENGINE=InnoDB;

-- =========================
-- 2) SAMPLE DATA
-- =========================

INSERT INTO Categories (Name) VALUES
('Công nghệ thông tin'),
('Sức khỏe & Đời sống'),
('Giáo dục'),
('Kinh doanh & Tài chính'),
('Giải trí'),
('Thể thao'),
('Du lịch'),
('Khoa học'),
('Chính trị & Xã hội'),
('Pháp luật');

INSERT INTO Users (Id_Author, Password, Fullname, Birthday, Gender, Mobile, Email, Role) VALUES
('admin01', 'Admin@1234', 'Nguyễn Văn Admin', '1980-01-15', b'1', '0901000001', 'admin01@tintuc.vn', b'1'),
('author01', 'Pass@1111', 'Lê Minh Tuấn', '1990-03-10', b'1', '0912111001', 'letuan@tintuc.vn', b'0'),
('author02', 'Pass@2222', 'Phạm Thị Lan', '1992-06-05', b'0', '0912111002', 'phamlan@tintuc.vn', b'0'),
('author03', 'Pass@3333', 'Hoàng Quốc Hùng', '1988-11-30', b'1', '0912111003', 'hoanghung@tintuc.vn', b'0');

INSERT INTO News (Title, Content, Image, PostedDate, ViewCount, Home, Id_Author, CategoryId) VALUES
('Trí tuệ nhân tạo thay đổi thế giới như thế nào?',
 'AI đang tác động mạnh mẽ đến mọi ngành nghề từ y tế, giáo dục đến sản xuất và dịch vụ...',
 'ai_world.jpg', '2024-10-01 08:00:00', 1520, b'1', 'author01', 1),

('5 thói quen giúp bạn sống khỏe mạnh mỗi ngày',
 'Duy trì lối sống lành mạnh không khó nếu bạn bắt đầu từ những thói quen nhỏ hằng ngày...',
 'healthy_life.jpg', '2024-10-02 09:00:00', 830, b'1', 'author02', 2),

('Xu hướng giáo dục trực tuyến năm 2024',
 'Học trực tuyến ngày càng phổ biến với sự hỗ trợ của công nghệ và nhu cầu linh hoạt...',
 'elearning.jpg', '2024-10-03 10:00:00', 670, b'0', 'author03', 3),

('Thị trường chứng khoán Việt Nam tháng 10/2024',
 'Chỉ số VN-Index dao động mạnh trong tháng 10 trước tác động của các yếu tố kinh tế vĩ mô...',
 'stock_market.jpg', '2024-10-04 08:30:00', 450, b'0', 'author01', 4),

('Top 10 phim hay nhất không thể bỏ lỡ năm nay',
 'Điện ảnh thế giới năm 2024 bùng nổ với nhiều tác phẩm xuất sắc từ Hollywood đến châu Á...',
 'movies_2024.jpg', '2024-10-05 11:00:00', 2100, b'1', 'author02', 5),

('SEA Games 33: Đoàn Việt Nam giành huy chương vàng',
 'Các vận động viên Việt Nam thi đấu xuất sắc và mang về nhiều huy chương tại SEA Games 33...',
 'seagames.jpg', '2024-10-06 07:00:00', 1850, b'1', 'author03', 6);

INSERT INTO Newsletters (Email, Enabled) VALUES
('user1@example.com', b'1'),
('user2@example.com', b'1'),
('user3@example.com', b'0');

-- =========================
-- 3) STORED PROCEDURES
-- =========================

DELIMITER $$

-- LOGIN
DROP PROCEDURE IF EXISTS spUser_Login $$
CREATE PROCEDURE spUser_Login (
    IN p_Id_Author VARCHAR(50),
    IN p_Password VARCHAR(255)
)
BEGIN
    SELECT *
    FROM Users
    WHERE Id_Author = p_Id_Author
      AND Password = p_Password;
END $$

-- USERS
DROP PROCEDURE IF EXISTS spUser_SelectAll $$
CREATE PROCEDURE spUser_SelectAll()
BEGIN
    SELECT * FROM Users;
END $$

DROP PROCEDURE IF EXISTS spUser_SelectById $$
CREATE PROCEDURE spUser_SelectById(
    IN p_Id_Author VARCHAR(50)
)
BEGIN
    SELECT * FROM Users WHERE Id_Author = p_Id_Author;
END $$

DROP PROCEDURE IF EXISTS spUser_Insert $$
CREATE PROCEDURE spUser_Insert(
    IN p_Id_Author VARCHAR(50),
    IN p_Password VARCHAR(255),
    IN p_Fullname VARCHAR(255),
    IN p_Birthday DATE,
    IN p_Gender BIT,
    IN p_Mobile VARCHAR(15),
    IN p_Email VARCHAR(255),
    IN p_Role BIT
)
BEGIN
    INSERT INTO Users(Id_Author, Password, Fullname, Birthday, Gender, Mobile, Email, Role)
    VALUES(p_Id_Author, p_Password, p_Fullname, p_Birthday, p_Gender, p_Mobile, p_Email, p_Role);
END $$

DROP PROCEDURE IF EXISTS spUser_Update $$
CREATE PROCEDURE spUser_Update(
    IN p_Id_Author VARCHAR(50),
    IN p_Password VARCHAR(255),
    IN p_Fullname VARCHAR(255),
    IN p_Birthday DATE,
    IN p_Gender BIT,
    IN p_Mobile VARCHAR(15),
    IN p_Email VARCHAR(255),
    IN p_Role BIT
)
BEGIN
    UPDATE Users
    SET Password = p_Password,
        Fullname = p_Fullname,
        Birthday = p_Birthday,
        Gender = p_Gender,
        Mobile = p_Mobile,
        Email = p_Email,
        Role = p_Role
    WHERE Id_Author = p_Id_Author;
END $$

DROP PROCEDURE IF EXISTS spUser_DeleteById $$
CREATE PROCEDURE spUser_DeleteById(
    IN p_Id_Author VARCHAR(50)
)
BEGIN
    DELETE FROM Users WHERE Id_Author = p_Id_Author;
END $$

-- CATEGORIES
DROP PROCEDURE IF EXISTS spCategory_SelectAll $$
CREATE PROCEDURE spCategory_SelectAll()
BEGIN
    SELECT * FROM Categories;
END $$

DROP PROCEDURE IF EXISTS spCategory_SelectById $$
CREATE PROCEDURE spCategory_SelectById(
    IN p_CategoryId INT
)
BEGIN
    SELECT * FROM Categories WHERE CategoryId = p_CategoryId;
END $$

DROP PROCEDURE IF EXISTS spCategory_Insert $$
CREATE PROCEDURE spCategory_Insert(
    IN p_Name VARCHAR(255)
)
BEGIN
    INSERT INTO Categories(Name) VALUES(p_Name);
END $$

DROP PROCEDURE IF EXISTS spCategory_Update $$
CREATE PROCEDURE spCategory_Update(
    IN p_CategoryId INT,
    IN p_Name VARCHAR(255)
)
BEGIN
    UPDATE Categories
    SET Name = p_Name
    WHERE CategoryId = p_CategoryId;
END $$

DROP PROCEDURE IF EXISTS spCategory_DeleteById $$
CREATE PROCEDURE spCategory_DeleteById(
    IN p_CategoryId INT
)
BEGIN
    DELETE FROM Categories WHERE CategoryId = p_CategoryId;
END $$

-- NEWS
DROP PROCEDURE IF EXISTS spNews_SelectAll $$
CREATE PROCEDURE spNews_SelectAll()
BEGIN
    SELECT * FROM News ORDER BY PostedDate DESC;
END $$

DROP PROCEDURE IF EXISTS spNews_SelectById $$
CREATE PROCEDURE spNews_SelectById(
    IN p_Id INT
)
BEGIN
    SELECT * FROM News WHERE Id = p_Id;
END $$

DROP PROCEDURE IF EXISTS spNews_Insert $$
CREATE PROCEDURE spNews_Insert(
    IN p_Title VARCHAR(255),
    IN p_Content LONGTEXT,
    IN p_Image VARCHAR(255),
    IN p_PostedDate DATETIME,
    IN p_ViewCount INT,
    IN p_Home BIT,
    IN p_Id_Author VARCHAR(50),
    IN p_CategoryId INT
)
BEGIN
    INSERT INTO News(Title, Content, Image, PostedDate, ViewCount, Home, Id_Author, CategoryId)
    VALUES(p_Title, p_Content, p_Image, p_PostedDate, p_ViewCount, p_Home, p_Id_Author, p_CategoryId);
END $$

DROP PROCEDURE IF EXISTS spNews_Update $$
CREATE PROCEDURE spNews_Update(
    IN p_Id INT,
    IN p_Title VARCHAR(255),
    IN p_Content LONGTEXT,
    IN p_Image VARCHAR(255),
    IN p_PostedDate DATETIME,
    IN p_ViewCount INT,
    IN p_Home BIT,
    IN p_Id_Author VARCHAR(50),
    IN p_CategoryId INT
)
BEGIN
    UPDATE News
    SET Title = p_Title,
        Content = p_Content,
        Image = p_Image,
        PostedDate = p_PostedDate,
        ViewCount = p_ViewCount,
        Home = p_Home,
        Id_Author = p_Id_Author,
        CategoryId = p_CategoryId
    WHERE Id = p_Id;
END $$

DROP PROCEDURE IF EXISTS spNews_DeleteById $$
CREATE PROCEDURE spNews_DeleteById(
    IN p_Id INT
)
BEGIN
    DELETE FROM News WHERE Id = p_Id;
END $$

DROP PROCEDURE IF EXISTS spNews_SelectByCategoryId $$
CREATE PROCEDURE spNews_SelectByCategoryId(
    IN p_CategoryId INT
)
BEGIN
    SELECT * FROM News
    WHERE CategoryId = p_CategoryId
    ORDER BY PostedDate DESC;
END $$

DROP PROCEDURE IF EXISTS spNews_SelectHome $$
CREATE PROCEDURE spNews_SelectHome()
BEGIN
    SELECT * FROM News
    WHERE Home = b'1'
    ORDER BY PostedDate DESC;
END $$

DROP PROCEDURE IF EXISTS spNews_SelectTopView $$
CREATE PROCEDURE spNews_SelectTopView(
    IN p_Limit INT
)
BEGIN
    SELECT * FROM News
    ORDER BY ViewCount DESC, PostedDate DESC
    LIMIT p_Limit;
END $$

DROP PROCEDURE IF EXISTS spNews_SelectNewest $$
CREATE PROCEDURE spNews_SelectNewest(
    IN p_Limit INT
)
BEGIN
    SELECT * FROM News
    ORDER BY PostedDate DESC
    LIMIT p_Limit;
END $$

DROP PROCEDURE IF EXISTS spNews_IncrementViewCount $$
CREATE PROCEDURE spNews_IncrementViewCount(
    IN p_Id INT
)
BEGIN
    UPDATE News
    SET ViewCount = ViewCount + 1
    WHERE Id = p_Id;
END $$

DROP PROCEDURE IF EXISTS spNews_SelectRelated $$
CREATE PROCEDURE spNews_SelectRelated(
    IN p_Id INT,
    IN p_CategoryId INT,
    IN p_Limit INT
)
BEGIN
    SELECT * FROM News
    WHERE CategoryId = p_CategoryId
      AND Id <> p_Id
    ORDER BY PostedDate DESC
    LIMIT p_Limit;
END $$

-- SEARCH NEWS
DROP PROCEDURE IF EXISTS spNews_Search $$
CREATE PROCEDURE spNews_Search(
    IN p_Keyword VARCHAR(255)
)
BEGIN
    SELECT * FROM News
    WHERE Title LIKE CONCAT('%', p_Keyword, '%')
       OR Content LIKE CONCAT('%', p_Keyword, '%')
    ORDER BY PostedDate DESC;
END $$

-- NEWSLETTERS
DROP PROCEDURE IF EXISTS spNewsletter_SelectAll $$
CREATE PROCEDURE spNewsletter_SelectAll()
BEGIN
    SELECT * FROM Newsletters;
END $$

DROP PROCEDURE IF EXISTS spNewsletter_Insert $$
CREATE PROCEDURE spNewsletter_Insert(
    IN p_Email VARCHAR(255),
    IN p_Enabled BIT
)
BEGIN
    INSERT INTO Newsletters(Email, Enabled)
    VALUES(p_Email, p_Enabled);
END $$

DROP PROCEDURE IF EXISTS spNewsletter_Update $$
CREATE PROCEDURE spNewsletter_Update(
    IN p_Email VARCHAR(255),
    IN p_Enabled BIT
)
BEGIN
    UPDATE Newsletters
    SET Enabled = p_Enabled
    WHERE Email = p_Email;
END $$

DROP PROCEDURE IF EXISTS spNewsletter_DeleteByEmail $$
CREATE PROCEDURE spNewsletter_DeleteByEmail(
    IN p_Email VARCHAR(255)
)
BEGIN
    DELETE FROM Newsletters WHERE Email = p_Email;
END $$

DELIMITER ;

-- =========================
-- 4) QUICK CHECK
-- =========================

SELECT 'DATABASE SETUP COMPLETE' AS status;
SELECT COUNT(*) AS total_categories FROM Categories;
SELECT COUNT(*) AS total_users FROM Users;
SELECT COUNT(*) AS total_news FROM News;
SELECT COUNT(*) AS total_newsletters FROM Newsletters;