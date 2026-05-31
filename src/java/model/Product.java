package model;

import java.sql.ResultSet;
import java.sql.SQLException;

public class Product {
    private int id, id_category, quantity;
    private String image, name;
    private double price;
    private boolean status;
    private String description; 

   
    public Product() {
    }

 
    public Product(int id, int id_category, int quantity, String image, String name, double price, boolean status, String description) {
        this.id = id;
        this.id_category = id_category;
        this.quantity = quantity;
        this.image = image;
        this.name = name;
        this.price = price;
        this.status = status;
        this.description = description; 
    }
    
    
    public Product(ResultSet rs) throws SQLException {
        this.id = rs.getInt("id");
        this.id_category = rs.getInt("id_category");
        this.status = rs.getBoolean("status");
        this.quantity = rs.getInt("quantity"); 
        this.image = rs.getString("image");
        this.name = rs.getString("name");
        this.price = rs.getDouble("price");
        this.description = rs.getString("description");
        
        if (this.description == null || this.description.isEmpty()) {
            this.description = "Không có mô tả chi tiết"; 
        }
    }


    public int getId() { return id; }
    public int getId_category() { return id_category; }
    public int getQuantity() { return quantity; }
    public String getImage() { return image; }
    public String getName() { return name; }
    public double getPrice() { return price; }
    public boolean isStatus() { return status; }
    public String getDescription() { return description; }

    
    public void setId(int id) { this.id = id; }
    public void setId_category(int id_category) { this.id_category = id_category; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public void setImage(String image) { this.image = image; }
    public void setName(String name) { this.name = name; }
    public void setPrice(double price) { this.price = price; }
    public void setStatus(boolean status) { this.status = status; }
    public void setDescription(String description) { this.description = description; }
}