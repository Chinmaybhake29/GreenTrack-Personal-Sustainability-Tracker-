package com.greentrack;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddHabitServlet")
public class AddHabitServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");

        // Only admin can add habit
        if (role == null || !role.equals("admin")) {
            response.sendRedirect("login.jsp");
            return;
        }

        String habitName = request.getParameter("habit_name");
        String pointsStr = request.getParameter("points");

        if (habitName == null || habitName.trim().isEmpty() || pointsStr == null) {
            response.sendRedirect("admin.jsp"); // you can add error message handling
            return;
        }

        int points = Integer.parseInt(pointsStr);
        int adminId = (int) session.getAttribute("userId"); // who added habit

        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/greentrack", "root", "29012002"
            );

            String sql = "INSERT INTO habits_master(habit_name, points, created_by) VALUES (?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setString(1, habitName);
            ps.setInt(2, points);
            ps.setInt(3, adminId);

            int row = ps.executeUpdate();

            if (row > 0) {
                response.sendRedirect("admin.jsp"); // habit added successfully
            } else {
                response.sendRedirect("admin.jsp"); // failed to add, could show error
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin.jsp");
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
