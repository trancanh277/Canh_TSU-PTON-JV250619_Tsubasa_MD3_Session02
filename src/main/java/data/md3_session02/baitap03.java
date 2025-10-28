package data.md3_session02;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet(name = "baitap03", value = "/baitap03")
public class baitap03 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    request.getRequestDispatcher("baitap03.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        double firstNumber = Double.parseDouble(request.getParameter("number1"));
        double secondNumber = Double.parseDouble(request.getParameter("number2"));
        String operator = request.getParameter("operation");
        double result = 0;
        String message = "";
        switch (operator) {
            case "+":
                result = firstNumber + secondNumber;
                break;
            case "-":
                result = firstNumber - secondNumber;
                break;
            case "*":
                result = firstNumber * secondNumber;
                break;
            case "/":
                if (secondNumber == 0) {
                    message = "You don’t divide for 0";

                } else {
                    result = firstNumber / secondNumber;

                }
                break;

        }
        request.setAttribute("result", message.isEmpty() ? result : message);
        request.getRequestDispatcher("result.jsp").forward(request, response);
    }}