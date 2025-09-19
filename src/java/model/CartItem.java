package model;

public class CartItem {
    private int customerId;
    private int foodId;
    private int quantity;
    private String name;
    private String imagePath;
    private double price;

    public CartItem() {
    }

    public CartItem(int customerId, int foodId, int quantity) {
        this.customerId = customerId;
        this.foodId = foodId;
        this.quantity = quantity;
    }

    // Getters and Setters

    public int getCustomerId() {
        return customerId;
    }

    public void setCustomerId(int customerId) {
        this.customerId = customerId;
    }

    public int getFoodId() {
        return foodId;
    }

    public void setFoodId(int foodId) {
        this.foodId = foodId;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public void setName(String name) {
       this.name=name; 
    }

    public void setPrice(double price) {
        this.price=price;
    }
    public void setImagePath(String imagePath) {
        this.imagePath=imagePath;
    }
}
