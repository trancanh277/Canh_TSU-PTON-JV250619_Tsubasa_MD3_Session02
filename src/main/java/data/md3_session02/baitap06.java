package data.md3_session02;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "baitap06", value = "/baitap06")
public class baitap06 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    ServletContext context = getServletContext();
        List<Product> products = (List<Product>) context.getAttribute("products");
        Integer id = Integer.parseInt(request.getParameter("id"));
        if (products != null) {
            products.removeIf(product -> product.getId()==id);
            System.out.println("Đã xóa thành công");
    }
    response.sendRedirect(request.getContextPath() + "/baitap04");
    }}