package model;

import java.sql.ResultSet;
import java.sql.SQLException;

public class User {
    private int id;
    private String name, email, phone, password, role;

    // Constructor mặc định (Nên có)
    public User() {
    }

    // Constructor tạo User mới từ Form
    public User(String name, String email, String phone, String password, String role) {
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.password = password;
        this.role = role;
    }

    // Constructor lấy dữ liệu từ ResultSet (Database)
    public User(ResultSet rs) throws SQLException {
        this.id = rs.getInt("id");
        this.name = rs.getString("name");
        this.email = rs.getString("email");
        this.phone = rs.getString("phone");
        this.password = rs.getString("password");
        this.role = rs.getString("role");
    }

    // --- GETTERS ---
    public int getId() { return id; }
    public String getName() { return name; }
    public String getEmail() { return email; }
    public String getPhone() { return phone; }
    public String getPassword() { return password; }
    public String getRole() { return role; }

    // --- SETTERS (Thêm mới để có thể gán giá trị khi cần) ---
    public void setId(int id) { this.id = id; }
    public void setName(String name) { this.name = name; }
    public void setEmail(String email) { this.email = email; }
    public void setPhone(String phone) { this.phone = phone; }
    public void setPassword(String password) { this.password = password; }
    public void setRole(String role) { this.role = role; }
}