package com.expense.dao;

import com.expense.model.Expense;
import com.expense.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ExpenseDAO {

    /* ---------------- EXISTING METHODS (NOT MODIFIED) ---------------- */

    public boolean addExpense(Expense e) throws Exception {
        String sql = "INSERT INTO expenses(user_id,category,amount,expense_date,note) VALUES(?,?,?,?,?)";
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, e.getUserId());
        ps.setString(2, e.getCategory());
        ps.setDouble(3, e.getAmount());
        ps.setDate(4, e.getExpenseDate());
        ps.setString(5, e.getNote());

        return ps.executeUpdate() > 0;
    }

    public List<Expense> getExpenses(int userId) throws Exception {
        List<Expense> list = new ArrayList<>();
        String sql = "SELECT * FROM expenses WHERE user_id=? ORDER BY expense_date DESC";

        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, userId);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Expense e = new Expense();
            e.setId(rs.getInt("id"));
            e.setUserId(rs.getInt("user_id"));
            e.setCategory(rs.getString("category"));
            e.setAmount(rs.getDouble("amount"));
            e.setExpenseDate(rs.getDate("expense_date"));
            e.setNote(rs.getString("note"));

            list.add(e);
        }
        return list;
    }

    public boolean deleteExpense(int id) throws Exception {
        String sql = "DELETE FROM expenses WHERE id=?";
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id);
        return ps.executeUpdate() > 0;
    }

    public Expense getExpenseById(int id) throws Exception {
        String sql = "SELECT * FROM expenses WHERE id=?";
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            Expense e = new Expense();
            e.setId(rs.getInt("id"));
            e.setUserId(rs.getInt("user_id"));
            e.setCategory(rs.getString("category"));
            e.setAmount(rs.getDouble("amount"));
            e.setExpenseDate(rs.getDate("expense_date"));
            e.setNote(rs.getString("note"));
            return e;
        }
        return null;
    }

    public boolean updateExpense(Expense e) throws Exception {
        String sql = "UPDATE expenses SET category=?, amount=?, expense_date=?, note=? WHERE id=?";
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, e.getCategory());
        ps.setDouble(2, e.getAmount());
        ps.setDate(3, e.getExpenseDate());
        ps.setString(4, e.getNote());
        ps.setInt(5, e.getId());

        return ps.executeUpdate() > 0;
    }


    /* ---------------- NEW METHODS (ONLY ADDITIONS — NO CHANGES ABOVE) ---------------- */

    // Get monthly total spent (used in dashboard)
    public double getTotalByUserMonth(int userId, int month, int year) throws Exception {
        String sql = "SELECT IFNULL(SUM(amount),0) AS total " +
                     "FROM expenses " +
                     "WHERE user_id=? AND MONTH(expense_date)=? AND YEAR(expense_date)=?";

        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, userId);
        ps.setInt(2, month);
        ps.setInt(3, year);

        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getDouble("total");
        }
        return 0.0;
    }

    // Get recent expenses for dashboard (limit 5 or 10)
    public List<Expense> getRecentExpenses(int userId, int limit) throws Exception {
        List<Expense> list = new ArrayList<>();
        String sql = "SELECT * FROM expenses WHERE user_id=? " +
                     "ORDER BY expense_date DESC LIMIT ?";

        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, userId);
        ps.setInt(2, limit);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Expense e = new Expense();
            e.setId(rs.getInt("id"));
            e.setUserId(rs.getInt("user_id"));
            e.setCategory(rs.getString("category"));
            e.setAmount(rs.getDouble("amount"));
            e.setExpenseDate(rs.getDate("expense_date"));
            e.setNote(rs.getString("note"));
            list.add(e);
        }

        return list;
    }
}
