<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Menu</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f8ff;
            margin: 0;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .header-bar {
            display: flex;
            justify-content: center;
            background: linear-gradient(145deg, #ffffff, #e6e9ef);
            padding: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .header-bar a {
            text-decoration: none;
            color: #007bff;
            font-weight: 600;
            padding: 10px 20px;
            margin: 5px;
            border-radius: 10px;
            transition: background 0.3s ease, color 0.3s ease;
        }

        .header-bar a:hover {
            background: #e6e9ef;
            color: #0056b3;
        }

        .content {
            flex: 1;
            padding: 10px;
            text-align: center;
        }

        .footer {
            background-color: transparent;
            color: #333;
            text-align: center;
            width: 100%;
            position: relative;
        }

        .footer img {
            max-width: 100%;
            height: auto;
        }

        .footer blockquote {
            font-style: italic;
            margin: 0;
            padding: 10px;
            border-left: 3px solid #007bff;
        }

        .footer p {
            margin: 0;
        }
    </style>
</head>
<body>
    <%
        // Retrieve username from URL parameter
        String username = request.getParameter("username");
        if (username == null || username.trim().isEmpty()) {
            username = "Guest";
        }

        // Fetch rollno from database using username
        String rollno = "Unknown";
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/signin", "root", "root");
            PreparedStatement pstmt = con.prepareStatement("SELECT rollno FROM student WHERE name = ?");
            pstmt.setString(1, username);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                rollno = rs.getString("rollno");
            }
            rs.close();
            pstmt.close();
            con.close();
        } catch (Exception e) {
            out.println("Database error: " + e.getMessage());
        }
    %>

    <header class="header-bar">
        <a href="display_books_student.jsp?username=<%= username %>&rollno=<%= rollno %>">Display Books</a>
        <a href="Student_issue_book.jsp?username=<%= username %>">Display Issued Books</a>
        <a href="Student_Fine.jsp?username=<%= username %>">Fine</a>
        <a href="Logout.jsp">Logout</a>
    </header>

    <div class="content">
        <h2>Hello, <%= username %></h2>
        <h4>Your Roll No: <%= rollno %></h4>
        <h4>Welcome to the Student Portal</h4>
        <p>Select an option from the menu above to get started.</p>
        <img src="./readingBenefits.jpg" alt="Library Image" width="300" height="300" style="border-radius: 100%">
    </div>

    <footer class="footer">
        <blockquote>
            "The only limit to our realization of tomorrow is our doubts of today." – Franklin D. Roosevelt
        </blockquote>
    </footer>
</body>
</html>
