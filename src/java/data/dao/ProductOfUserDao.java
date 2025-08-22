/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.ProductOfUser;

/**
 *
 * @author Admin
 */
public interface ProductOfUserDao {
    public List<ProductOfUser> findAll(int id_user);
    public boolean insert(int id_user,int id_product, int quantity);
    public boolean update(int id_user,int id_product, int quantity);
    public boolean delete(int id_user,int id_product);
    public boolean deleteUser(int id_user);
    public boolean checkProductUser(int id_user,int id_product);
    public int getTotalQuantity(int id_user);
}
