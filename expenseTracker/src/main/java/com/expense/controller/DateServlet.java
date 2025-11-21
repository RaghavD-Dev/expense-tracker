package com.expense.controller;

import com.expense.dao.DateDAO;
import com.expense.model.ImportantDate;
import com.expense.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/date")
public class DateServlet extends HttpServlet {

    private final DateDAO dao = new DateDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");

        try {
            if ("add".equals(action)) {

                ImportantDate d = new ImportantDate();
                d.setUserId(user.getId());
                d.setTitle(req.getParameter("title"));
                d.setDueDate(Date.valueOf(req.getParameter("due_date")));
                d.setNotifyBefore(Integer.parseInt(req.getParameter("notify_before")));
                d.setType(req.getParameter("type"));

                dao.addDate(d);

                // FIXED
                resp.sendRedirect("date");
                return;
            }

            if ("delete".equals(action)) {

                int id = Integer.parseInt(req.getParameter("id"));
                dao.deleteDate(id);

                // FIXED
                resp.sendRedirect("date");
                return;
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        try {
            req.setAttribute("dates", dao.getDatesByUser(user.getId()));
            req.getRequestDispatcher("listDates.jsp").forward(req, resp);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
