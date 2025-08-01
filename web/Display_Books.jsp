<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%!
    Connection con = null;
    Statement stmt;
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
    con = connect();
    String query = "SELECT * FROM book";
    stmt = con.createStatement();
    rs = stmt.executeQuery(query);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Display Books</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f8ff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            color: #333;
        }

        .container {
            background: linear-gradient(145deg, #ffffff, #e6e9ef);
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1), 0 4px 6px rgba(0, 0, 0, 0.1);
            max-width: 90%;
            width: 100%;
            border: 1px solid #e0e0e0;
            box-sizing: border-box;
            text-align: center;
        }

        h1 {
            margin-bottom: 20px;
            font-size: 26px;
            color: #1f1f1f;
            font-weight: 700;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
        }

        table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 20px;
            background: #ffffff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
            color: #333;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .button {
            display: inline-block;
            padding: 12px 20px;
            font-size: 16px;
            color: white;
            background: linear-gradient(90deg, #007bff, #0056b3);
            text-decoration: none;
            border-radius: 10px;
            transition: background 0.3s ease, transform 0.3s ease;
            box-sizing: border-box;
            border: none;
            margin-top: 20px;
        }

        .button:hover {
            background: linear-gradient(90deg, #0056b3, #007bff);
            transform: scale(1.05);
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Books Available in Library</h1>
        <table>
            <tr>
                <th>ID</th>
                <th>Book Name</th>
                <th>Author Name</th>
                <th>Publisher Name</th>
                <th>No of Available Copies</th>
            </tr>
            <%
            while (rs.next()) {
                String id = rs.getString(1);
                String name = rs.getString(2);
                String author = rs.getString(3);
                String publisher = rs.getString(4);
                String noac = rs.getString(5);
            %>
            <tr>
                <td><%= id %></td>
                <td><%= name %></td>
                <td><%= author %></td>
                <td><%= publisher %></td>
                <td><%= noac %></td>
            </tr>
            <%
            }
            %>
        </table>
        <a href="Admin_Menu.jsp" class="button">Back to Menu</a>
    </div>
</body>
</html>
