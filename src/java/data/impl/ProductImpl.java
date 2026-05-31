package data.impl;

import data.dao.ProductDao;
import data.driver.MySQLDriver;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Product;

public class ProductImpl implements ProductDao {

  
    private Product createProductFromRS(ResultSet rs) throws SQLException {
        int id = rs.getInt("id");
        int id_category = rs.getInt("id_category");
        int quantity = rs.getInt("quantity");
        String name = rs.getString("name");
        String image = rs.getString("image");
        double price = rs.getDouble("price");
        boolean status = rs.getBoolean("status");
        
        
        String description = "Sản phẩm chính hãng";
        try {
            
            String dbDesc = rs.getString("description");
            if (dbDesc != null) {
                description = dbDesc;
            }
        } catch (SQLException e) {
           
        }

        return new Product(id, id_category, quantity, image, name, price, status, description);
    }

    @Override
    public List<Product> findAll() {
        return findAllProduct();
    }

    @Override
    public List<Product> findAllProduct() {
        List<Product> listProduct = new ArrayList<>();
        String sql = "SELECT * FROM products ORDER BY id DESC"; 
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement sttm = con.prepareStatement(sql);
             ResultSet rs = sttm.executeQuery()) {
            while (rs.next()) {
                listProduct.add(createProductFromRS(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, "Lỗi lấy danh sách sản phẩm", ex);
        }
        return listProduct;
    }

   

    @Override
public void insert(Product p) {
  
    String sql = "INSERT INTO products (name, image, price, quantity, status, id_category) VALUES (?, ?, ?, ?, ?, ?)";
    try (Connection conn = MySQLDriver.getConnection();
         PreparedStatement sttm = conn.prepareStatement(sql)) {
        
        sttm.setString(1, p.getName());
        sttm.setString(2, p.getImage());
        sttm.setDouble(3, p.getPrice());
        sttm.setInt(4, p.getQuantity());
        sttm.setInt(5, p.isStatus() ? 1 : 0);
        sttm.setInt(6, p.getId_category());
        
        sttm.executeUpdate();
    } catch (Exception e) {
        e.printStackTrace();
    }
}

    @Override
    public void update(Product p) {
        String sql = "UPDATE products SET name=?, image=?, price=?, id_category=?, quantity=?, status=?, description=? WHERE id=?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement sttm = con.prepareStatement(sql)) {
            
            sttm.setString(1, p.getName());
            sttm.setString(2, p.getImage());
            sttm.setDouble(3, p.getPrice());
            sttm.setInt(4, p.getId_category());
            sttm.setInt(5, p.getQuantity());
            sttm.setBoolean(6, p.isStatus());
            sttm.setString(7, p.getDescription());
            sttm.setInt(8, p.getId());
            
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, "Lỗi khi Update sản phẩm ID: " + p.getId(), ex);
        }
    }

    @Override
    public void delete(int id) {
        String sql = "DELETE FROM products WHERE id = ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement sttm = con.prepareStatement(sql)) {
            sttm.setInt(1, id);
            sttm.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, "Lỗi khi xóa sản phẩm ID: " + id, ex);
        }
    }

    @Override
    public Product findById(int id) {
        String sql = "SELECT * FROM products WHERE id = ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement sttm = con.prepareStatement(sql)) {
            sttm.setInt(1, id);
            try (ResultSet rs = sttm.executeQuery()) {
                if (rs.next()) {
                    return createProductFromRS(rs);
                }
            }
        } catch (SQLException ex) { 
            ex.printStackTrace(); 
        }
        return null;
    }



    @Override
    public List<Product> findProductByCategory(int id_category) {
        List<Product> listProduct = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE id_category = ? AND status = 1"; // Chỉ lấy xe đang bán
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement sttm = con.prepareStatement(sql)) {
            sttm.setInt(1, id_category);
            try (ResultSet rs = sttm.executeQuery()) {
                while (rs.next()) {
                    listProduct.add(createProductFromRS(rs));
                }
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return listProduct;
    }

    @Override
    public Product findProduct(int id_product) {
        return findById(id_product); 
    }

    @Override
    public List<Product> searchByName(String keyword) {
        List<Product> list = new ArrayList<>();
       
        String sql = "SELECT * FROM products WHERE name LIKE ? AND status = 1"; 
        
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement sttm = con.prepareStatement(sql)) {
            
            sttm.setString(1, "%" + keyword + "%"); 
            try (ResultSet rs = sttm.executeQuery()) {
                while (rs.next()) {
                    list.add(createProductFromRS(rs));
                }
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return list;
    }
}