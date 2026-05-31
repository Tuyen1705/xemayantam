package model;

/**
 * Lớp đại diện cho một mục trong giỏ hàng
 */
public class CartItem {
    private Product product; // Đối tượng sản phẩm (chứa id, name, price...)
    private int quantity;    // Số lượng khách đặt

    public CartItem() {
    }

    public CartItem(Product product, int quantity) {
        this.product = product;
        this.quantity = quantity;
    }

    // BẮT BUỘC phải có các phương thức Getter/Setter dưới đây:
    
    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}