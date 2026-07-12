package com.lostfound.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lostfound.dao.UserDAO;
import com.lostfound.model.User;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        User user = new User();

        user.setFullname(fullname);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(role);

        UserDAO dao = new UserDAO();

        if (dao.emailExists(email)) {

            response.sendRedirect("register.jsp?msg=exists");

        } else {

            boolean status = dao.registerUser(user);

            if (status) {

                response.sendRedirect("login.jsp?msg=registered");

            } else {

                response.sendRedirect("register.jsp?msg=failed");

            }

        }

    }

}