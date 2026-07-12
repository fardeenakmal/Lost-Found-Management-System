package com.lostfound.servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.lostfound.dao.ItemDAO;
import com.lostfound.model.Item;

@WebServlet("/ViewReportsServlet")
public class ViewReportsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        ItemDAO dao = new ItemDAO();

        ArrayList<Item> list = dao.getAllItems();

        request.setAttribute("items", list);

        request.getRequestDispatcher("viewReports.jsp").forward(request, response);
    }
}