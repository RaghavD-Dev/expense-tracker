package com.expense.controller;

import com.expense.dao.UserDAO;
import com.expense.model.User;
import com.expense.util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    // ---------------------------- GET (VIEW STUDENTS) ----------------------------
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("user") : null;

        if (u == null || !"ADMIN".equals(u.getRole())) {
            resp.sendRedirect("login.jsp");
            return;
        }

        try {
            List<User> list = new ArrayList<>();

            String sql = "SELECT * FROM users WHERE role='STUDENT'";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    User std = new User();
                    std.setId(rs.getInt("id"));
                    std.setName(rs.getString("name"));
                    std.setEmail(rs.getString("email"));
                    std.setRole(rs.getString("role"));
                    list.add(std);
                }
            }

            req.setAttribute("students", list);
            req.getRequestDispatcher("admin/viewStudents.jsp").forward(req, resp);

        } catch (Exception e) {
            throw new ServletException("Error loading student list", e);
        }
    }


    // ---------------------------- POST (ACTIONS) ----------------------------
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        try {
            if ("delete".equals(action)) {
                deleteStudent(req, resp);
            }
            else if ("announce".equals(action)) {
                sendAnnouncement(req, resp);
            }
            else {
                resp.sendRedirect("AdminServlet");
            }

        } catch (Exception e) {
            throw new ServletException("Admin action failed", e);
        }
    }


    // ---------------------------- DELETE STUDENT ----------------------------
    private void deleteStudent(HttpServletRequest req, HttpServletResponse resp)
            throws Exception {

        int id = Integer.parseInt(req.getParameter("id"));

        String sql = "DELETE FROM users WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }

        resp.sendRedirect("AdminServlet");
    }


    // ---------------------------- SEND ANNOUNCEMENT ----------------------------
    private void sendAnnouncement(HttpServletRequest req, HttpServletResponse resp)
            throws Exception {

        String message = req.getParameter("message");

        // You can integrate email/SMS Notification here

        req.setAttribute("msg", "Announcement Sent Successfully!");
        req.setAttribute("announcementText", message);

        req.getRequestDispatcher("admin/announcements.jsp").forward(req, resp);
    }

}
