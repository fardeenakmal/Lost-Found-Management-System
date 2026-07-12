package com.lostfound.servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.lostfound.dao.ItemDAO;
import com.lostfound.model.Item;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");

        ItemDAO dao = new ItemDAO();

        ArrayList<Item> list = dao.searchItems(keyword);

        request.setAttribute("items", list);

        request.getRequestDispatcher("search.jsp").forward(request, response);
    }
}