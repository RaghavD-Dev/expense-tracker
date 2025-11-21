package com.expense.controller;

import com.expense.dao.ExpenseDAO;
import com.expense.model.Expense;
import com.expense.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/expense")
public class ExpenseServlet extends HttpServlet {

    private final ExpenseDAO expenseDAO = new ExpenseDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // ------------------ SESSION & USER CHECK ------------------
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");

        try {
            if (action == null) {
                resp.sendRedirect("listExpenses.jsp");
                return;
            }

            // ------------------ ADD EXPENSE ------------------
            if (action.equals("add")) {

                Expense e = new Expense();
                e.setUserId(user.getId());
                e.setCategory(req.getParameter("category"));
                e.setAmount(Double.parseDouble(req.getParameter("amount")));
                e.setExpenseDate(Date.valueOf(req.getParameter("expense_date")));
                e.setNote(req.getParameter("note"));

                expenseDAO.addExpense(e);

                resp.sendRedirect("listExpenses.jsp");
                return;
            }

            // ------------------ UPDATE EXPENSE ------------------
            if (action.equals("update")) {

                Expense e = new Expense();
                e.setId(Integer.parseInt(req.getParameter("id")));
                e.setCategory(req.getParameter("category"));
                e.setAmount(Double.parseDouble(req.getParameter("amount")));
                e.setExpenseDate(Date.valueOf(req.getParameter("expense_date")));
                e.setNote(req.getParameter("note"));

                expenseDAO.updateExpense(e);

                resp.sendRedirect("listExpenses.jsp");
                return;
            }

            // ------------------ DELETE EXPENSE ------------------
            if (action.equals("delete")) {

                int id = Integer.parseInt(req.getParameter("id"));
                expenseDAO.deleteExpense(id);

                resp.sendRedirect("listExpenses.jsp");
                return;
            }

            // ------------------ FALLBACK ------------------
            resp.sendRedirect("listExpenses.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Error processing expense");
            req.getRequestDispatcher("error.jsp").forward(req, resp);
        }
    }
}
