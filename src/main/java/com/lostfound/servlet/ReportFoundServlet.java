package com.lostfound.servlet;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.lostfound.dao.ItemDAO;
import com.lostfound.model.Item;
import com.lostfound.model.User;

@WebServlet("/ReportFoundServlet")
public class ReportFoundServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        User user = (User) session.getAttribute("user");

        Item item = new Item();

        item.setItemName(request.getParameter("itemName"));
        item.setCategory(request.getParameter("category"));
        item.setDescription(request.getParameter("description"));
        item.setLocation(request.getParameter("location"));
        item.setReportType("Found");
        item.setReportDate(Date.valueOf(request.getParameter("reportDate")));
        item.setStatus("Pending");
        item.setReportedBy(user.getId());

        ItemDAO dao = new ItemDAO();

        if (dao.addItem(item)) {

            response.sendRedirect("dashboard.jsp?msg=foundsuccess");

        } else {

            response.sendRedirect("reportFound.jsp?msg=failed");

        }

    }

}