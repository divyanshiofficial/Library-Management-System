<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>

<%!
    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    int countInt = 0;

    // Establishes a connection to the database
    Connection connect() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/signin", "root", "root");
        } catch (Exception e) {
            e.printStackTrace(); // Print stack trace for debugging
        }
        return con;
    }

    void serial() {
        try {
            String s = "select count(*) as counter from book";
            pstmt = con.prepareStatement(s);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                countInt = rs.getInt("counter");
            }
            countInt++;
        } catch (Exception e) {
            e.printStackTrace(); // Print stack trace for debugging
        }
    }
%>

<%
    con = connect();
    serial();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Insert Book</title>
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
            padding: 10px;
            border-radius: 10px;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1), 0 3px 6px rgba(0, 0, 0, 0.1);
            max-width: 600px;
            width: 100%;
            border: 1px solid #e0e0e0;
            box-sizing: border-box;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .container:hover {
            transform: scale(1.02);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2), 0 5px 10px rgba(0, 0, 0, 0.1);
        }

        .form-title {
            margin-bottom: 15px;
            font-size: 22px;
            text-align: center;
            color: #1f1f1f;
            font-weight: 700;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-size: 14px;
            color: #666;
            font-weight: 500;
        }

        .form-group input {
            width: 350px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 8px;
            background: #f9f9f9;
            box-sizing: border-box;
        }

        .form-group input:focus {
            border-color: #007bff;
            outline: none;
            box-shadow: 0 0 4px rgba(0, 123, 255, 0.3);
        }

        .form-group button {
            width: 200px;
            padding: 10px;
            background: linear-gradient(90deg, #007bff, #0056b3);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: background 0.3s ease, transform 0.3s ease;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .form-group button:hover {
            background: linear-gradient(90deg, #0056b3, #007bff);
            transform: scale(1.05);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="form-title">Insert Book</div>
        <form action="insertbookpage.jsp" method="post">
            <div class="form-group">
                <label for="sno">S.No:</label>
                <input type="text" name="sno" value="<%= countInt %>" required readonly>
            </div>
            <div class="form-group">
                <label for="title">Name:</label>
                <input type="text" name="name" required>
            </div>
            <div class="form-group">
                <label for="author">Author:</label>
                <input type="text" name="author" required>
            </div>
            <div class="form-group">
                <label for="publisher">Publisher:</label>
                <input type="text" name="publisher" required>
            </div>
            <div class="form-group">
                <label for="noofcopies">No of Copies:</label>
                <input type="text" name="noc" required>
            </div>
            <div class="form-group">
                <button type="submit">Insert Book</button>
            </div>
        </form>
    </div>
</body>
</html>
