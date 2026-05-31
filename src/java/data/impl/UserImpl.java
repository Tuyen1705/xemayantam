/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.UserDao;
import data.driver.MySQLDriver;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.User;

public class UserImpl implements UserDao {
    
   
    @Override
    public User findUser(String emailphone, String password) {
        String sql;
        
        if(emailphone != null && emailphone.contains("@"))
            sql = "SELECT * FROM users WHERE email = ? AND password = ?";
        else if (emailphone != null)
            sql = "SELECT * FROM users WHERE phone = ? AND password = ?";
        else
            return null; 
       
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement sttm = con.prepareStatement(sql)) {
            
            sttm.setString(1, emailphone);
            sttm.setString(2, password); 
            try (ResultSet rs = sttm.executeQuery()) {
                if(rs.next()) return new User(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    @Override
    public boolean isUsernameExist(String emailOrPhone) {
        String sql;
        if(emailOrPhone == null) return false;
        
      
        if(emailOrPhone.contains("@"))
            sql = "SELECT COUNT(*) FROM users WHERE email = ?";
        else
            sql = "SELECT COUNT(*) FROM users WHERE phone = ?";
            
      
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement sttm = con.prepareStatement(sql)) {
            
            sttm.setString(1, emailOrPhone);
            try (ResultSet rs = sttm.executeQuery()) {
                if(rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }
    
    
    @Override
    public boolean insertUser(User user) {
        String str = "INSERT INTO users(name, email, phone, password, role) VALUES(?, ?, ?, ?, ?)"; 
        
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement sttm = con.prepareStatement(str)){
            sttm.setString(1, user.getName());
            sttm.setString(2, user.getEmail());
            sttm.setString(3, user.getPhone());
            sttm.setString(4, user.getPassword());
            sttm.setString(5, user.getRole());
            
            int rowsAffected = sttm.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException ex) {
           
            System.err.println("SQL INSERT ERROR: " + ex.getMessage());
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, "Lỗi khi chèn User vào DB", ex);
            return false;
        }
    }
    
  
    @Override
    public User findUser(String emailphone) {
        if (emailphone == null) return null;
        return null;
    }

    @Override
    public void insertUser(String name, String email, String phone, String password) {
      
    }
}