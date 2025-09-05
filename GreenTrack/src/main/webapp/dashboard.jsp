<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    HttpSession session1 = request.getSession(false);
    if (session1 == null || session1.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = (int) session1.getAttribute("userId");
    String userName = (String) session1.getAttribute("userName");

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    int totalPoints = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/greentrack", "root", "29012002");

        ps = con.prepareStatement("SELECT total_points FROM leaderboard WHERE user_id=?");
        ps.setInt(1, userId);
        rs = ps.executeQuery();
        if (rs.next()) {
            totalPoints = rs.getInt("total_points");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>GreenTrack Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f9f4;
            margin: 0;
            padding: 0;
            text-align: center;
        }

        header {
            padding: 30px 20px 10px;
        }

        h2 {
            color: #2e7d32;
            font-size: 2em;
            margin-bottom: 10px;
        }

        h3 {
            color: #388e3c;
            margin-top: 30px;
        }

        form {
            background: #fff;
            padding: 20px;
            margin: auto;
            width: 60%;
            max-width: 500px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 10px;
            text-align: left;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
            color: #2e7d32;
        }

        select, input[type="submit"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            background-color: #66bb6a;
            color: white;
            font-weight: bold;
            cursor: pointer;
            margin-top: 20px;
        }

        input[type="submit"]:hover {
            background-color: #4caf50;
        }

        table {
            margin: 30px auto;
            border-collapse: collapse;
            width: 80%;
            background: #fff;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 15px;
            border-bottom: 1px solid #ddd;
        }

        th {
            background: #66bb6a;
            color: white;
        }

        tr:hover {
            background-color: #f1f8f1;
        }

        .nav-links {
            margin-top: 20px;
        }

        .nav-links a {
            text-decoration: none;
            color: white;
            background-color: #66bb6a;
            padding: 10px 16px;
            margin: 0 10px;
            border-radius: 6px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .nav-links a:hover {
            background-color: #4caf50;
        }

        footer {
            margin-top: 40px;
            padding: 20px;
            font-size: 0.9em;
            color: #888;
        }
    </style>
</head>
<body>
    <header>
        <h2>Welcome, <%= userName %> &#127793;</h2> <!-- 🌱 -->
        <h3>Your Total Score: <%= totalPoints %> points</h3>
    </header>

    <h3>Log Eco-Friendly Habit</h3>
    <form action="HabitServlet" method="post">
        <label for="habit">Choose Habit:</label>
        <select name="habitId" id="habit" required>
            <%
                try {
                    ps = con.prepareStatement("SELECT * FROM habits_master");
                    rs = ps.executeQuery();
                    while (rs.next()) {
            %>
                <option value="<%= rs.getInt("habit_id") %>">
                    <%= rs.getString("habit_name") %> (+<%= rs.getInt("points") %>)
                </option>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>
        </select>
        <input type="submit" value="Add Habit">
    </form>

    <h3>&#127757; Top Eco-Friendly Users</h3> <!-- 🌍 -->
    <table>
        <tr>
            <th>Rank</th>
            <th>Name</th>
            <th>Points</th>
        </tr>
        <%
            try {
                ps = con.prepareStatement("SELECT u.name, l.total_points FROM leaderboard l JOIN users u ON l.user_id = u.id ORDER BY l.total_points DESC LIMIT 5");
                rs = ps.executeQuery();
                int rank = 1;
                while (rs.next()) {
        %>
            <tr>
                <td><%= rank++ %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getInt("total_points") %></td>
            </tr>
        <%
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </table>

    <div class="nav-links">
        <a href="logout.jsp">Logout</a>
        <a href="leaderboard.jsp">Leaderboard</a>
    </div>

    <footer>
        &copy; 2025 GreenTrack. All rights reserved.
    </footer>
</body>
</html>