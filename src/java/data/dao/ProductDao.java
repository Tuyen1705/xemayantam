/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Product;
/**
 *
 * @author Admin
 */
public interface ProductDao {
     public List<Product> findAllProduct();
    public Product findProduct(int id_product);
    public List<Product> findProductByCategory(int id_category);
    Product findById(int id);
    public List<Product> findAll();
    void insert(Product p);        // Thêm dòng này
    void update(Product p);        // Thêm dòng này
    void delete(int id);
    List<Product> searchByName(String keyword);
}
