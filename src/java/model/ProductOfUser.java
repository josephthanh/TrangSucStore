/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Admin
 */
public class ProductOfUser {
    private int id_product;
    private int id_user;
    private int quantity;

    public ProductOfUser(int id_product, int id_user, int quantity) {
        this.id_product = id_product;
        this.id_user = id_user;
        this.quantity = quantity;
    }

    public int getId_product() {
        return id_product;
    }

    public int getId_user() {
        return id_user;
    }

    public int getQuantity() {
        return quantity;
    }
    
    
}
