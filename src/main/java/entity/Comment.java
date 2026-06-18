package entity;
import java.sql.Timestamp;

public class Comment {
    private int id;
    private int newsId;
    private String guestName;
    private String content;
    private Timestamp createdDate;

    // Chuột phải -> Source -> Generate Getters and Setters nhé!
    // Bạn nhớ tạo thêm Constructor có tham số (newsId, guestName, content) để tiện dùng.
    public Comment() {}
    public Comment(int newsId, String guestName, String content) {
        this.newsId = newsId;
        this.guestName = guestName;
        this.content = content;
    }
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getNewsId() { return newsId; }
    public void setNewsId(int newsId) { this.newsId = newsId; }
    public String getGuestName() { return guestName; }
    public void setGuestName(String guestName) { this.guestName = guestName; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public Timestamp getCreatedDate() { return createdDate; }
    public void setCreatedDate(Timestamp createdDate) { this.createdDate = createdDate; }
}