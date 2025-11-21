package com.expense.dao;

import com.expense.model.ImportantDate;
import com.expense.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DateDAO {

    /* ---------------- EXISTING FUNCTIONS (NOT MODIFIED) ---------------- */

    public boolean addDate(ImportantDate d) throws Exception {
        String sql = "INSERT INTO important_dates(user_id,title,due_date,notify_before,type) VALUES(?,?,?,?,?)";
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, d.getUserId());
        ps.setString(2, d.getTitle());
        ps.setDate(3, d.getDueDate());
        ps.setInt(4, d.getNotifyBefore());
        ps.setString(5, d.getType());

        return ps.executeUpdate() > 0;
    }

    public List<ImportantDate> getDatesByUser(int userId) throws Exception {
        List<ImportantDate> list = new ArrayList<>();
        String sql = "SELECT * FROM important_dates WHERE user_id=? ORDER BY due_date";

        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, userId);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            ImportantDate d = new ImportantDate();
            d.setId(rs.getInt("id"));
            d.setUserId(rs.getInt("user_id"));
            d.setTitle(rs.getString("title"));
            d.setDueDate(rs.getDate("due_date"));
            d.setNotifyBefore(rs.getInt("notify_before"));
            d.setType(rs.getString("type"));
            list.add(d);
        }
        return list;
    }

    public boolean deleteDate(int id) throws Exception {
        String sql = "DELETE FROM important_dates WHERE id=?";
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);
        return ps.executeUpdate() > 0;
    }

    public ImportantDate getDateById(int id) throws Exception {
        String sql = "SELECT * FROM important_dates WHERE id=?";
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            ImportantDate d = new ImportantDate();
            d.setId(rs.getInt("id"));
            d.setUserId(rs.getInt("user_id"));
            d.setTitle(rs.getString("title"));
            d.setDueDate(rs.getDate("due_date"));
            d.setNotifyBefore(rs.getInt("notify_before"));
            d.setType(rs.getString("type"));
            return d;
        }
        return null;
    }



    /* ---------------- NEW METHODS (ONLY ADDITIONS — DO NOT BREAK ANYTHING) ---------------- */

    /**
     * Dashboard needs: upcoming important dates in next X days (for a single user)
     */
    public List<ImportantDate> findUpcomingWithinDays(int userId, int days) throws Exception {
        List<ImportantDate> list = new ArrayList<>();
        String sql =
                "SELECT * FROM important_dates " +
                "WHERE user_id=? " +
                "AND DATEDIFF(due_date, CURDATE()) BETWEEN 0 AND ? " +
                "ORDER BY due_date ASC";

        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, userId);
        ps.setInt(2, days);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            ImportantDate d = new ImportantDate();
            d.setId(rs.getInt("id"));
            d.setUserId(rs.getInt("user_id"));
            d.setTitle(rs.getString("title"));
            d.setDueDate(rs.getDate("due_date"));
            d.setNotifyBefore(rs.getInt("notify_before"));
            d.setType(rs.getString("type"));
            list.add(d);
        }

        return list;
    }

    /**
     * Dashboard.jsp uses: findUpcomingWithinDays(7)
     * But without passing userId.
     * This method returns ALL user's upcoming dates.
     */
    public List<ImportantDate> findUpcomingWithinDays(int days) throws Exception {
        List<ImportantDate> list = new ArrayList<>();
        String sql =
                "SELECT * FROM important_dates " +
                "WHERE DATEDIFF(due_date, CURDATE()) BETWEEN 0 AND ? " +
                "ORDER BY due_date ASC";

        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, days);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            ImportantDate d = new ImportantDate();
            d.setId(rs.getInt("id"));
            d.setUserId(rs.getInt("user_id"));
            d.setTitle(rs.getString("title"));
            d.setDueDate(rs.getDate("due_date"));
            d.setNotifyBefore(rs.getInt("notify_before"));
            d.setType(rs.getString("type"));
            list.add(d);
        }

        return list;
    }

}
