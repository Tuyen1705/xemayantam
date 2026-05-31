/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.CategoryDao;
import data.driver.MySQLDriver;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Category;

/**
 *
 * @author Admin
 */
public class CategoryImpl implements CategoryDao {
    
    @Override
    public List<Category> findAllCategory() {
        List<Category> listCategory = new ArrayList<>();
        Connection con = MySQLDriver.getConnection(); 
        
       
        if (con == null) {
            System.err.println("Lỗi: Không thể kết nối đến cơ sở dữ liệu (con is null). Kiểm tra lại MySQLDriver.");
            return listCategory; 
        }

        String str = "select * from categories"; 

        try {
            PreparedStatement sttm = con.prepareStatement(str);
            ResultSet rs = sttm.executeQuery();
            
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                listCategory.add(new Category(id, name));
            }
            
           
            rs.close();
            sttm.close();
            con.close(); 
            
        } catch (SQLException ex) {
            Logger.getLogger(CategoryImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        return listCategory;
    }

    @Override
    public void insertCategory(String name) {
       
    }

    @Override
    public void deleteCategory(int id) {
           }

    @Override
    public void updateCategory(int id, String name, String newName) {
        
    }
}