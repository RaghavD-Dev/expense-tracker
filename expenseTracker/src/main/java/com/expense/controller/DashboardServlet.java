package com.expense.controller;

import com.expense.dao.ExpenseDAO;
import com.expense.dao.DateDAO;
import com.expense.dao.BudgetDAO;
import com.expense.model.Expense;
import com.expense.model.ImportantDate;
import com.expense.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {

    private final ExpenseDAO expenseDAO = new ExpenseDAO();
    private final DateDAO dateDAO = new DateDAO();
    private final BudgetDAO budgetDAO = new BudgetDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Ensure user logged in
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        try {

            // -----------------------------------------
            // Current Month & Year
            // -----------------------------------------
            Calendar cal = Calendar.getInstance();
            int month = cal.get(Calendar.MONTH) + 1;
            int year = cal.get(Calendar.YEAR);

            // -----------------------------------------
            // Fetch Data
            // -----------------------------------------

            // All expenses
            List<Expense> recentExpenses = expenseDAO.getExpenses(user.getId());

            // Upcoming important dates (next 7 days)
            List<ImportantDate> upcomingDates =
                    dateDAO.findUpcomingWithinDays(user.getId(), 7);

            // Total spent this month
            double totalSpent = expenseDAO.getTotalByUserMonth(user.getId(), month, year);

            // Get budget for this month
         // Fetch current month budget
            double monthlyBudget = budgetDAO.getBudget(user.getId(), month, year);

            // If nothing found FOR THIS MONTH, fallback only IF last budget > 0
            if (monthlyBudget <= 0) {
                double lastBudget = budgetDAO.getLastBudget(user.getId());
                if (lastBudget > 0) {
                    monthlyBudget = lastBudget;
                }
            }


            // Safe default: if user NEVER set budget
            if (monthlyBudget < 0) {
                monthlyBudget = 0;
            }

            // Remaining budget
            double remainingBudget = monthlyBudget - totalSpent;
            if (remainingBudget < 0) remainingBudget = 0;

            // -----------------------------------------
            // Smart Suggestions
            // -----------------------------------------

            String suggestion;

            if (monthlyBudget == 0) {
                suggestion = "Set a monthly budget to monitor your spending effectively.";
            } else if (totalSpent > monthlyBudget) {
                suggestion = "⚠ You exceeded your monthly budget. Adjust upcoming expenses.";
            } else if ((totalSpent / monthlyBudget) > 0.80) {
                suggestion = "⚠ You have used more than 80% of your budget. Spend carefully.";
            } else if ((totalSpent / monthlyBudget) > 0.50) {
                suggestion = "🙂 Your spending is moderate. You're halfway through your budget.";
            } else {
                suggestion = "✔ Great! You are well within your monthly budget.";
            }

            // -----------------------------------------
            // Send Data to JSP
            // -----------------------------------------
            req.setAttribute("expenses", recentExpenses);
            req.setAttribute("importantDates", upcomingDates);
            req.setAttribute("totalSpent", totalSpent);
            req.setAttribute("monthlyBudget", monthlyBudget);
            req.setAttribute("remainingBudget", remainingBudget);
            req.setAttribute("suggestion", suggestion);

            req.getRequestDispatcher("dashboard.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Unable to load dashboard data.");
            req.getRequestDispatcher("dashboard.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doGet(req, resp);
    }
}
