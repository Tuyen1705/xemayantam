import java.io.IOException;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

// Sửa urlPatterns để bao gồm cả "/admin"
@WebFilter(filterName = "AdminFilter", urlPatterns = {"/admin", "/admin/*", "/admin-category", "/admin-order"})
public class AdminFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        User user = (User) req.getSession().getAttribute("user");

        // Kiểm tra đúng role "admin" như trong database của bạn
        if (user != null && "admin".equals(user.getRole())) {
            chain.doFilter(request, response); // Cho phép vào
        } else {
            // Nếu không phải admin hoặc chưa đăng nhập, trả về home kèm cảnh báo
            res.sendRedirect(req.getContextPath() + "/home?error=no-permission");
        }
    }
}