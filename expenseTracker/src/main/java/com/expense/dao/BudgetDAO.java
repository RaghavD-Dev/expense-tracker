package com.expense.dao;

import com.expense.util.DBConnection;
import java.sql.*;

public class BudgetDAO {

    /**
     * Saves or updates the monthly budget for a user.
     * If an entry already exists for this user/month/year, it updates the amount.
     */
    public void saveOrUpdateBudget(int userId, int month, int year, double amount) throws Exception {

        String sql = "INSERT INTO budget (user_id, month, year, amount) " +
                     "VALUES (?, ?, ?, ?) " +
                     "ON DUPLICATE KEY UPDATE amount = VALUES(amount)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, month);
            ps.setInt(3, year);
            ps.setDouble(4, amount);

            ps.executeUpdate();
        }
    }

    /**
     * Gets the monthly budget set by the user.
     * Returns 0 if no budget entry exists.
     */
    public double getBudget(int userId, int month, int year) throws Exception {

        String sql = "SELECT amount FROM budget WHERE user_id=? AND month=? AND year=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, month);
            ps.setInt(3, year);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("amount");
                }
            }
        }

        return 0.0;  // no budget found
    }


    /**
     * Optional — Get last set budget for user (any month/year).
     * Useful to pre-fill budget even if month changed.
     */
    public double getLastBudget(int userId) throws Exception {

        String sql = "SELECT amount FROM budget WHERE user_id=? ORDER BY year DESC, month DESC LIMIT 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("amount");
                }
            }
        }

        return 0.0;
    }
}
