/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.CartItem;
import model.Order;

/**
 *
 * @author Admin
 */
public interface OrderDao {
    List<Order> findAll();
    void updateStatus(int orderId, String status);
    Order findById(int id);
    void insertOrder(Order order, List<CartItem> items);
}
