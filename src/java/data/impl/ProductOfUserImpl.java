/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.ProductOfUserDao;
import data.driver.MySQLDriver;
import java.sql.Connection;
import data.dao.ProductOfUserDao;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Product;
import model.ProductOfUser;

/**
 *
 * @author Admin
 */
public class ProductOfUserImpl implements ProductOfUserDao {

    Connection con = MySQLDriver.getConnection();

    @Override
    public List<ProductOfUser> findAll(int id_user) {
        List<ProductOfUser> listProductOfUser = new ArrayList<>();
        String sql = "select * from productofuser where id_user = '" + id_user + "'";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                int id_product = rs.getInt("id_product");
                int quantity = rs.getInt("quantity");
                listProductOfUser.add(new ProductOfUser(id_product, id_user, quantity));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProductOfUser;
    }

    @Override
    public boolean insert(int id_user, int id_product, int quantity) {
        String sql = "insert into productofuser(id_user, id_product, quantity)"
                + "values('" + id_user + "','" + id_product + "','" + quantity + "')";
        PreparedStatement sttm;
        try {
            sttm = con.prepareStatement(sql);
            return sttm.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }

    @Override
    public boolean update(int id_user, int id_product, int quantity) {
        String sql = "update productofuser set quantity = quantity + '" + quantity + "'"
                + "where id_user='" + id_user + "'and id_product='" + id_product + "'";
        PreparedStatement sttm;
        try {
            sttm = con.prepareStatement(sql);
            return sttm.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }

    @Override
    public boolean checkProductUser(int id_user, int id_product) {
        String sql = "select 1 from productofuser where id_user='" + id_user + "'and id_product='" + id_product + "'";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            return rs.next();
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }

    @Override
    public int getTotalQuantity(int id_user) {
        int total = 0;
        String sql = "select sum(quantity) as total from productofuser where id_user = '" + id_user + "'";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                total = rs.getInt("total");
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return total;
    }

    @Override
    public boolean delete(int id_user, int id_product) {
        String sql = "delete from productofuser "
                + "where id_user ='" + id_user + "'and id_product ='" + id_product + "'";
        PreparedStatement sttm;
        try {
            sttm = con.prepareStatement(sql);
            return sttm.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }

    @Override
    public boolean deleteUser(int id_user) {
        String sql = "delete from productofuser "
                + "where id_user ='" + id_user + "'";
        PreparedStatement sttm;
        try {
            sttm = con.prepareStatement(sql);
            return sttm.executeUpdate() > 0;
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }
}