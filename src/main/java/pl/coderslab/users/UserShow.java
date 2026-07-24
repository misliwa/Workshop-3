package pl.coderslab.users;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import pl.coderslab.entity.User;
import pl.coderslab.entity.UserDao;

import java.io.IOException;

@WebServlet("/user/show")
public class UserShow extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idParameter = request.getParameter("id");

        try{
            int id = Integer.parseInt(idParameter);
            UserDao userDao = new UserDao();
            User user = userDao.read(id);

            if(user != null){
                request.setAttribute("user", user);
                getServletContext().getRequestDispatcher("/users/show.jsp")
                        .forward(request, response);
            }else{
                response.sendRedirect("/user/list");
            }
        }catch (NumberFormatException e){
            System.out.println("Nieporawny numer id");
            response.sendRedirect("/user/list");
        }

    }
}