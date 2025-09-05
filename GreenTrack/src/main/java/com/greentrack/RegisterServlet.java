package com.greentrack;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.security.MessageDigest;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        RequestDispatcher rd;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/greentrack", "root", "29012002");

            PreparedStatement ps = con.prepareStatement("INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password); 
            ps.setString(4, role);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                request.setAttribute("message", "Registration successful! Please log in.");
                rd = request.getRequestDispatcher("login.jsp");
            } else {
                request.setAttribute("message", "Failed to register.");
                rd = request.getRequestDispatcher("register.jsp");
            }
            rd.forward(request, response);

        } catch (Exception e) {
            request.setAttribute("message", "Error: " + e.getMessage());
            rd = request.getRequestDispatcher("register.jsp");
            rd.forward(request, response);
        }
    }
}
