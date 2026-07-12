package com.lostfound.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.lostfound.model.Item;
import com.lostfound.util.DBConnection;

public class ItemDAO {

    private Connection con;

    public ItemDAO() {
        con = DBConnection.getConnection();
    }

    // =============================
    // Add Lost / Found Item
    // =============================

    public boolean addItem(Item item) {

        boolean status = false;

        try {

            String sql = "INSERT INTO items(item_name,category,description,location,report_type,report_date,status,reported_by) VALUES(?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, item.getItemName());
            ps.setString(2, item.getCategory());
            ps.setString(3, item.getDescription());
            ps.setString(4, item.getLocation());
            ps.setString(5, item.getReportType());
            ps.setDate(6, item.getReportDate());
            ps.setString(7, item.getStatus());
            ps.setInt(8, item.getReportedBy());

            int i = ps.executeUpdate();

            if (i > 0) {

                status = true;

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;

    }

    // =============================
    // View All Reports
    // =============================

    public ArrayList<Item> getAllItems() {

        ArrayList<Item> list = new ArrayList<>();

        try {

            String sql = "SELECT items.*, users.fullname FROM items INNER JOIN users ON items.reported_by = users.id ORDER BY items.id DESC";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Item item = new Item();

                item.setId(rs.getInt("id"));
                item.setItemName(rs.getString("item_name"));
                item.setCategory(rs.getString("category"));
                item.setDescription(rs.getString("description"));
                item.setLocation(rs.getString("location"));
                item.setReportType(rs.getString("report_type"));
                item.setReportDate(rs.getDate("report_date"));
                item.setStatus(rs.getString("status"));
                item.setReportedBy(rs.getInt("reported_by"));
                item.setReportedByName(rs.getString("fullname"));

                list.add(item);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return list;

    }
    // =============================
    // Search Items
    // =============================

    public ArrayList<Item> searchItems(String keyword) {

        ArrayList<Item> list = new ArrayList<>();

        try {

            String sql = "SELECT items.*, users.fullname FROM items INNER JOIN users ON items.reported_by = users.id WHERE item_name LIKE ? OR category LIKE ? ORDER BY items.id DESC";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Item item = new Item();

                item.setId(rs.getInt("id"));
                item.setItemName(rs.getString("item_name"));
                item.setCategory(rs.getString("category"));
                item.setDescription(rs.getString("description"));
                item.setLocation(rs.getString("location"));
                item.setReportType(rs.getString("report_type"));
                item.setReportDate(rs.getDate("report_date"));
                item.setStatus(rs.getString("status"));
                item.setReportedBy(rs.getInt("reported_by"));
                item.setReportedByName(rs.getString("fullname"));

                list.add(item);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return list;

    }

    // =============================
    // Mark Item as Claimed
    // =============================

    public boolean markAsClaimed(int id) {

        boolean status = false;

        try {

            String sql = "UPDATE items SET status='Claimed' WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            int i = ps.executeUpdate();

            if (i > 0) {

                status = true;

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;

    }

    // =============================
    // Delete Item
    // =============================

    public boolean deleteItem(int id) {

        boolean status = false;

        try {

            String sql = "DELETE FROM items WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            int i = ps.executeUpdate();

            if (i > 0) {

                status = true;

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;

    }
    // =============================
    // Dashboard Statistics
    // =============================

    public int getLostCount() {

        int count = 0;

        try {

            String sql = "SELECT COUNT(*) FROM items WHERE report_type='Lost'";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                count = rs.getInt(1);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return count;

    }

    public int getFoundCount() {

        int count = 0;

        try {

            String sql = "SELECT COUNT(*) FROM items WHERE report_type='Found'";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                count = rs.getInt(1);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return count;

    }

    public int getClaimedCount() {

        int count = 0;

        try {

            String sql = "SELECT COUNT(*) FROM items WHERE status='Claimed'";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                count = rs.getInt(1);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return count;

    }

    public int getPendingCount() {

        int count = 0;

        try {

            String sql = "SELECT COUNT(*) FROM items WHERE status='Pending'";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                count = rs.getInt(1);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return count;

    }

}