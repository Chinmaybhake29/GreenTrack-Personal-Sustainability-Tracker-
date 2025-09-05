package com.greentrack;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/HabitServlet")
public class HabitServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/greentrack";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "29012002";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int habitId = Integer.parseInt(request.getParameter("habitId"));
        int points = 0;

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // 1. Get habit points
            ps = con.prepareStatement("SELECT points FROM habits_master WHERE habit_id=?");
            ps.setInt(1, habitId);
            rs = ps.executeQuery();
            if (rs.next()) {
                points = rs.getInt("points");
            }
            rs.close();
            ps.close();

            // 2. Insert into user_habits
            ps = con.prepareStatement("INSERT INTO user_habits (user_id, habit_id, log_date) VALUES (?,?,CURDATE())");
            ps.setInt(1, userId);
            ps.setInt(2, habitId);
            ps.executeUpdate();
            ps.close();

            // 3. Update leaderboard
            ps = con.prepareStatement("SELECT total_points FROM leaderboard WHERE user_id=?");
            ps.setInt(1, userId);
            rs = ps.executeQuery();

            if (rs.next()) {
                // Update existing score
                int currentPoints = rs.getInt("total_points");
                int newPoints = currentPoints + points;

                rs.close();
                ps.close();

                ps = con.prepareStatement("UPDATE leaderboard SET total_points=? WHERE user_id=?");
                ps.setInt(1, newPoints);
                ps.setInt(2, userId);
                ps.executeUpdate();
            } else {
                // New entry for this user
                rs.close();
                ps.close();

                ps = con.prepareStatement("INSERT INTO leaderboard (user_id, total_points) VALUES (?,?)");
                ps.setInt(1, userId);
                ps.setInt(2, points);
                ps.executeUpdate();
            }

            // Redirect back
            response.sendRedirect("dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}
