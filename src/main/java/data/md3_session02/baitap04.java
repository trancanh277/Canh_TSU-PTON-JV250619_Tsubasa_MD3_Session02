package data.md3_session02;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "baitap04", value = "/baitap04")
public class baitap04 extends HttpServlet {
    private final List<Product> products = new ArrayList<Product>();
    @Override
    public void init() throws ServletException{
        products.add(new Product(1,"Gạo Lứt","Mô tả gạo lứt",20000,"https://login.medlatec.vn//ImagePath/images/20211127/20211127_gao-lut-co-tot-khong-2.png"));
        products.add(new Product(2,"Lạc Rang","Mô tả lạc rang",5000,"https://danviet.ex-cdn.com/files/f1/296231569849192448/2022/8/5/lac-rang-muoi-1659687349531461745645.jpeg"));
        products.add(new Product(3,"Muối Vừng","Mô tả muối vừng",50000,"https://cf.shopee.vn/file/85a100e6c30d8fa0535802b12f179cb1"));
        ServletContext context = getServletContext();
        context.setAttribute("products", products);
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("products", products);
        request.getRequestDispatcher("baitap04.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}