<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<%!
    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    Connection connect() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/signin", "root", "root");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
%>

<%
    String username = request.getParameter("username");
    if (username == null || username.trim().isEmpty()) {
        username = "Guest";
    }

    con = connect();
    String query = "SELECT * FROM issue";
    pstmt = con.prepareStatement(query);
    rs = pstmt.executeQuery();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Issued Books</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #f0f4ff, #e0ecff);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            width: 100%;
            max-width: 1100px;
            background: #ffffff;
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.15);
        }

        h1 {
            text-align: center;
            font-size: 30px;
            margin-bottom: 30px;
            color: #2d2d2d;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th, td {
            padding: 14px 16px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #007bff;
            color: white;
            font-weight: 600;
        }

        tr:hover {
            background-color: #f1f8ff;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .button {
            display: block;
            width: fit-content;
            margin: 30px auto 0;
            padding: 12px 30px;
            font-size: 16px;
            font-weight: 500;
            background-color: #007bff;
            color: #fff;
            border: none;
            border-radius: 8px;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .button:hover {
            background-color: #0056b3;
            transform: translateY(-2px);
        }

        @media screen and (max-width: 768px) {
            table, th, td {
                font-size: 14px;
            }

            .container {
                padding: 20px;
            }

            h1 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Issued Books</h1>
        <table>
            <tr>
                <th>Roll No</th>
                <th>Name</th>
                <th>Class</th>
                <th>Book Name</th>
                <th>Author</th>
                <th>Publisher</th>
                <th>Date of Issue</th>
                <th>Date of Return</th>
            </tr>
            <%
                boolean hasResults = false;
                while (rs.next()) {
                    hasResults = true;
            %>
            <tr>
                <td><%= rs.getString(1) %></td>
                <td><%= rs.getString(2) %></td>
                <td><%= rs.getString(3) %></td>
                <td><%= rs.getString(4) %></td>
                <td><%= rs.getString(5) %></td>
                <td><%= rs.getString(6) %></td>
                <td><%= rs.getString(7) %></td>
                <td><%= rs.getString(8) %></td>
            </tr>
            <%
                }
                if (!hasResults) {
            %>
            <tr>
                <td colspan="8" style="text-align:center; color: #555;">No books issued to this user.</td>
            </tr>
            <%
                }
            %>
        </table>
        <a href="Admin_Menu.jsp" class="button">Back to Menu</a>
    </div>
</body>
</html>

<%
    try {
        if (rs != null) rs.close();
        if (pstmt != null) pstmt.close();
        if (con != null) con.close();
    } catch (SQLException e) {
        e.printStackTrace();
    }
%>
