package com.expense.controller;

import com.expense.dao.UserDAO;
import com.expense.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/AuthServlet")
public class AuthServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        UserDAO dao = new UserDAO();

        try {
            // LOGIN
            if ("login".equals(action)) {
                String email = req.getParameter("email");
                String pass = req.getParameter("password");

                User u = dao.login(email, pass);

                if (u != null) {
                    HttpSession session = req.getSession();
                    session.setAttribute("user", u);

                    if ("ADMIN".equals(u.getRole())) {
                        resp.sendRedirect("admin/adminDashboard.jsp");
                    } else {
                        resp.sendRedirect("dashboard.jsp");
                    }
                } else {
                    req.setAttribute("error", "Invalid Email or Password");
                    req.getRequestDispatcher("login.jsp").forward(req, resp);
                }
            }

            // REGISTER
            else if ("register".equals(action)) {
                User u = new User();
                u.setName(req.getParameter("name"));
                u.setEmail(req.getParameter("email"));
                u.setPassword(req.getParameter("password"));

                dao.register(u);

                resp.sendRedirect("login.jsp");
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
