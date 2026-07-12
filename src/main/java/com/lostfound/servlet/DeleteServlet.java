package com.lostfound.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lostfound.dao.ItemDAO;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        ItemDAO dao = new ItemDAO();

        boolean status = dao.deleteItem(id);

        if (status) {

            response.sendRedirect("ViewReportsServlet?msg=deleted");

        } else {

            response.sendRedirect("ViewReportsServlet?msg=error");

        }

    }

}