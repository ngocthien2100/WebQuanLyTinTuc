# WebQuanLyTinTuc

WebQuanLyTinTuc la ung dung web quan ly va doc tin tuc duoc xay dung bang Java Servlet/JSP, Maven va MySQL. Project phu hop cho bai tap lon hoac do an mon lap trinh web Java, gom phan doc tin cho nguoi dung va phan quan tri noi dung cho admin/tac gia.

## Tinh nang chinh

- Hien thi trang chu tin tuc, tin noi bat, tin moi nhat va tin xem nhieu.
- Xem chi tiet bai viet, tang luot xem va hien thi bai viet lien quan.
- Loc tin theo danh muc.
- Luu lich su doc tin gan day bang cookie.
- Dang ky, dang nhap va dang xuat tai khoan.
- Phan quyen:
  - Admin quan ly danh muc, nguoi dung va tat ca bai viet.
  - Tac gia/phong vien quan ly bai viet cua chinh minh.
- CRUD bai viet, danh muc, nguoi dung.
- Upload anh dai dien cho bai viet.
- Dang ky nhan newsletter.
- Gui email chao mung khi dang ky newsletter va gui email thong bao khi co bai viet moi.
- Dashboard thong ke so luong bai viet theo danh muc.
- Binh luan bai viet theo ten khach.

## Cong nghe su dung

- Java 21
- Jakarta Servlet API 6.0
- JSP/JSTL
- Maven
- MySQL 8
- JDBC + Stored Procedure
- Jakarta Mail
- HTML/CSS

## Cau truc thu muc

```text
WebQuanLyTinTuc/
├── pom.xml
├── src/main/java/
│   ├── dao/              # DAO interface va implementation
│   ├── entity/           # Entity model
│   ├── servlet/          # Controller servlet
│   ├── utils/Jdbc.java   # Ket noi va tien ich JDBC
│   └── database.sql      # Script tao database, bang, du lieu mau, stored procedure
└── src/main/webapp/
    ├── assets/css/       # CSS giao dien
    ├── views/            # JSP views
    ├── WEB-INF/web.xml
    └── index.jsp         # Redirect ve /home
```

## Database

Script database nam tai:

```text
src/main/java/database.sql
```

Script nay tao database `News`, cac bang chinh va stored procedure:

- `Categories`
- `Users`
- `News`
- `Newsletters`

Chay script bang MySQL Workbench, DBeaver hoac command line:

```bash
mysql -u root -p < src/main/java/database.sql
```

Thong tin ket noi hien duoc cau hinh trong:

```text
src/main/java/utils/Jdbc.java
```

Mac dinh ung dung ket noi toi database:

```text
jdbc:mysql://localhost:3306/News
```

Neu may cua ban dung username/password MySQL khac, hay sua lai `username` va `password` trong `Jdbc.java`.

## Tai khoan mau

Sau khi import `database.sql`, co the dang nhap bang cac tai khoan mau:

| Vai tro | Tai khoan | Mat khau |
| --- | --- | --- |
| Admin | `admin01` | `Admin@1234` |
| Tac gia | `author01` | `Pass@1111` |
| Tac gia | `author02` | `Pass@2222` |
| Tac gia | `author03` | `Pass@3333` |

## Cach chay project

### Yeu cau moi truong

- JDK 21
- Maven
- MySQL 8
- Apache Tomcat 10.1+ hoac server tuong thich Jakarta Servlet 6
- Eclipse IDE for Enterprise Java and Web Developers hoac IDE tuong duong

### Chay bang Eclipse

1. Clone repository:

```bash
git clone https://github.com/ngocthien2100/WebQuanLyTinTuc.git
```

2. Import project vao Eclipse:

```text
File -> Import -> Existing Maven Projects
```

3. Chay `src/main/java/database.sql` trong MySQL.

4. Kiem tra lai cau hinh database trong `src/main/java/utils/Jdbc.java`.

5. Add project vao Tomcat 10.1+ va start server.

6. Truy cap:

```text
http://localhost:8080/WebQuanLyTinTuc/
```

Ung dung se redirect ve:

```text
/home
```

### Build bang Maven

```bash
mvn clean package
```

File WAR sau khi build nam trong:

```text
target/
```

## Cac route chinh

| Route | Chuc nang |
| --- | --- |
| `/home` | Trang chu doc tin |
| `/detail?id={id}` | Chi tiet bai viet |
| `/category-news?id={id}` | Danh sach tin theo danh muc |
| `/login` | Dang nhap |
| `/logout` | Dang xuat |
| `/register` | Dang ky tai khoan |
| `/news/index` | Quan ly bai viet |
| `/category/index` | Quan ly danh muc |
| `/user/index` | Quan ly nguoi dung |
| `/dashboard` | Dashboard thong ke |
| `/newsletter/register` | Dang ky nhan ban tin |
| `/mail` | Test gui email |

## Cau hinh email

Chuc nang gui email dang dung Gmail SMTP thong qua Jakarta Mail. Cau hinh nam trong:

```text
src/main/java/servlet/MailServlet.java
src/main/java/servlet/NewsletterServlet.java
```

Nen chuyen email va app password ra bien moi truong hoac file cau hinh rieng khi trien khai that, khong nen hard-code thong tin dang nhap trong source code.

## Ghi chu ky thuat

- Project dung annotation `@WebServlet` de khai bao route, `web.xml` chu yeu khai bao welcome file.
- Tang DAO goi stored procedure trong MySQL thong qua `Jdbc.executeQueryCallable()` va `Jdbc.executeUpdateCallable()`.
- Password nguoi dung trong du lieu mau hien dang luu dang plain text. Neu nang cap project, nen hash password bang BCrypt hoac Argon2.
- Code binh luan dang thao tac voi bang `Comments`, nhung script `database.sql` hien chua tao bang nay. Neu dung tinh nang binh luan, can bo sung bang `Comments` vao database.
- Dashboard co truy van thong ke trong `NewsDAOImpl#getNewsCountByCategory()`. Can dam bao ten cot join dung voi schema `Categories(CategoryId)` va `News(CategoryId)`.
- Cac file upload anh duoc luu trong thu muc deploy cua server tai `uploads/news`.

## Tac gia

Repository: <https://github.com/ngocthien2100/WebQuanLyTinTuc>
