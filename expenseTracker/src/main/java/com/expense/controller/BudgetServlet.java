package com.expense.controller;

import com.expense.dao.BudgetDAO;
import com.expense.model.User;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Calendar;

@WebServlet("/budget")
public class BudgetServlet extends HttpServlet {

    private final BudgetDAO budgetDAO = new BudgetDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Ensure user is logged in
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        try {
            String amountStr = req.getParameter("amount");

            // If empty input → do nothing → keep old budget
            if (amountStr == null || amountStr.trim().isEmpty()) {
                resp.sendRedirect("DashboardServlet");
                return;
            }

            double amount = Double.parseDouble(amountStr);

            // No negative values
            if (amount < 0) amount = 0;

            // Current month-year
            Calendar cal = Calendar.getInstance();
            int month = cal.get(Calendar.MONTH) + 1;
            int year = cal.get(Calendar.YEAR);

            // Save/update budget for this month
            budgetDAO.saveOrUpdateBudget(user.getId(), month, year, amount);

            // Also save this as LAST BUDGET for future months
            // (DashboardServlet automatically loads last budget if monthly is missing)

            // Done → back to dashboard
            resp.sendRedirect("DashboardServlet");

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error while saving budget", e);
        }
    }
}
