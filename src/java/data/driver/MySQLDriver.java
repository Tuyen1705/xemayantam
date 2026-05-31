package data.driver;

import data.utils.Constant;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Admin
 */
public class MySQLDriver {
    
    public static Connection getConnection() {
        Connection con = null;
        try {
            // 1. Tải Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // 2. Thiết lập kết nối
            con = DriverManager.getConnection(Constant.URL_DB, Constant.USER, Constant.PASS);
            
            // Nếu kết nối thành công, trả về con
            return con;
            
        } catch (ClassNotFoundException ex) {
            // Lỗi không tìm thấy Driver JAR (quên add thư viện)
            Logger.getLogger(MySQLDriver.class.getName()).log(Level.SEVERE, "Lỗi: Không tìm thấy Driver JDBC.", ex);
            
        } catch (SQLException ex) {
            // Lỗi kết nối (sai URL, User, Pass, hoặc DB chưa chạy)
            Logger.getLogger(MySQLDriver.class.getName()).log(Level.SEVERE, "Lỗi: Kết nối SQL thất bại. Kiểm tra Constant và trạng thái MySQL.", ex);
        }
        
        // Nếu bất kỳ lỗi nào xảy ra trong khối try, chương trình sẽ nhảy xuống đây và trả về null.
        return null;
    }
}