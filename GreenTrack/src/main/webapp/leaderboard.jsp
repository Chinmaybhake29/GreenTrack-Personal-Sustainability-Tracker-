<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>GreenTrack - Leaderboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: 'Segoe UI Emoji', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f9f4;
            margin: 0;
            padding: 0;
            text-align: center;
        }

        h1 {
            color: #2e7d32;
            margin-top: 30px;
            font-size: 2.5em;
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

    <h1>&#127793; GreenTrack Leaderboard</h1> <!-- 🌱 -->

    <table>
        <tr>
            <th>Rank</th>
            <th>User</th>
            <th>Total Points</th>
            <th>Last Updated</th>
        </tr>

        <%
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;
            int rank = 1;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greentrack", "root", "29012002");

                String sql = "SELECT u.name, l.total_points, l.last_updated " +
                             "FROM leaderboard l JOIN users u ON l.user_id = u.id " +
                             "ORDER BY l.total_points DESC LIMIT 10";

                stmt = conn.createStatement();
                rs = stmt.executeQuery(sql);

                while (rs.next()) {
        %>
            <tr>
                <td><%= rank++ %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getInt("total_points") %></td>
                <td><%= rs.getTimestamp("last_updated") %></td>
            </tr>
        <%
                }
            } catch (Exception e) {
        %>
            <tr><td colspan="4">Error: <%= e.getMessage() %></td></tr>
        <%
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                } catch (Exception ex) {
                    out.println("<tr><td colspan='4'>Cleanup Error: " + ex.getMessage() + "</td></tr>");
                }
            }
        %>
    </table>

    <div class="nav-links">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="logout.jsp">Logout</a>
    </div>

    <footer>
        &copy; 2025 GreenTrack. All rights reserved.
    </footer>
</body>
</html>