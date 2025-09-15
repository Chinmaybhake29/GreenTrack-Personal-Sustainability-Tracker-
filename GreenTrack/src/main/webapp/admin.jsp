<%@ page import="java.sql.*" %>
<%@ page import="javax.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("admin")) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
    String url = "jdbc:mysql://localhost:3306/greentrack";
    String user = "root";
    String pass = "29012002";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - GreenTrack</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css"> <!-- Optional external CSS -->
    <style>
        body {
            font-family: 'Segoe UI Emoji', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
            margin: 0;
        }

        .container {
            width: 90%;
            margin: auto;
            padding: 20px;
        }

        h2 {
            color: #2e7d32;
            font-size: 2.2em;
            margin-bottom: 10px;
        }

        h3 {
            color: #388e3c;
            margin-top: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            background: #fff;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 12px;
            border-bottom: 1px solid #ccc;
            text-align: center;
        }

        th {
            background: #388e3c;
            color: white;
        }

        tr:hover {
            background-color: #f1f8f1;
        }

        .form-box {
            background: #fff;
            padding: 20px;
            margin-top: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
        }

        .form-box input {
            padding: 10px;
            margin: 10px 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
            width: 45%;
            box-sizing: border-box;
        }

        .btn {
            padding: 10px 20px;
            background: #388e3c;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 6px;
            font-weight: bold;
        }

        .btn:hover {
            background: #2e7d32;
        }

        footer {
            margin-top: 40px;
            padding: 20px;
            font-size: 0.9em;
            color: #888;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>&#127793; GreenTrack - Admin Dashboard</h2> <!-- 🌱 -->

        <!-- Add new habit -->
        <div class="form-box">
            <h3>Add New Eco Habit</h3>
            <form action="AddHabitServlet" method="post">
                <input type="text" name="habit_name" placeholder="Habit Name" required>
                <input type="number" name="points" placeholder="Points" required>
                <button type="submit" class="btn">Add Habit</button>
            </form>
        </div>

		<!-- Habbits Registered -->
		<h3>Registered Habbits </h3>
		<table>
			<tr>
				<th>ID</th>
				<th>Habit Name</th>
				<th>Point</th>
				<th>Created By</th>
			</tr>
			<%
			try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(url, user, pass);
                stmt = conn.createStatement();
                rs = stmt.executeQuery("SELECT * FROM habits_master");
                while (rs.next()) {
			%>
			<tr>
				<td><%= rs.getInt("habit_id") %></td>
				<td><%= rs.getString("habit_name") %></td>
				<td><%= rs.getInt("points") %></td>
				<td><%= rs.getString("created_by") %></td>
			</tr>
			<%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='4'>Error: " + e.getMessage() + "</td></tr>");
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
        <!-- Show users -->
        <h3>Registered Users</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Role</th>
            </tr>
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection(url, user, pass);
                    stmt = conn.createStatement();
                    rs = stmt.executeQuery("SELECT * FROM users");
                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("role") %></td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='4'>Error: " + e.getMessage() + "</td></tr>");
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

        <!-- Show leaderboard -->
        <h3>Leaderboard</h3>
        <table>
            <tr>
                <th>Rank</th>
                <th>User</th>
                <th>Total Points</th>
            </tr>
            <%
                try {
                    conn = DriverManager.getConnection(url, user, pass);
                    stmt = conn.createStatement();
                    rs = stmt.executeQuery("SELECT u.name, l.total_points FROM leaderboard l JOIN users u ON l.user_id=u.id ORDER BY l.total_points DESC LIMIT 10");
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
                    out.println("<tr><td colspan='3'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (stmt != null) stmt.close();
                        if (conn != null) conn.close();
                    } catch (Exception ex) {
                        out.println("<tr><td colspan='3'>Cleanup Error: " + ex.getMessage() + "</td></tr>");
                    }
                }
            %>
        </table>
		<a href="logout.jsp">Logout</a>
        <footer>
            &copy; 2025 GreenTrack. All rights reserved.
        </footer>
    </div>
</body>
</html>