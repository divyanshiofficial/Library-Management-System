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
    // Connect to DB
    con = connect();

    // Prepare SQL query
    String query = "SELECT * FROM fine";
    pstmt = con.prepareStatement(query);
    rs = pstmt.executeQuery();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Fine Table</title>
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
        <h1>Fine Table</h1>
        <table>
            <tr>
                <th>Roll No</th>
                <th>Book Name</th>
                <th>Date of Return</th>
                <th>Date of Return</th>
                <th>Fine</th>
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
               
            </tr>
            <%
                }
                if (!hasResults) {
            %>
            <tr>
                <td colspan="8" style="text-align:center; color: #555;">No books issued.</td>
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
    // Close resources
    try {
        if (rs != null) rs.close();
        if (pstmt != null) pstmt.close();
        if (con != null) con.close();
    } catch (SQLException e) {
        e.printStackTrace();
    }
%>
