<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student issue book</title>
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
            padding: 20px;
            text-align: center;
        }

        table {
            width: 100%;
            max-width: 1100px;
            margin: 20px auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            border-radius: 8px;
            overflow: hidden;
        }

        th, td {
            padding: 14px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .footer {
            background-color: transparent;
            color: #333;
            text-align: center;
            width: 100%;
            padding: 10px 0;
        }

        .footer blockquote {
            font-style: italic;
            margin: 0;
            padding: 10px;
            border-left: 3px solid #007bff;
        }
    </style>
</head>
<body>
<%
    String username = request.getParameter("username");
    String rollno = "Unknown";

    if (username == null || username.trim().isEmpty()) {
        username = "Guest";
    } else {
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
            out.println("Error: " + e.getMessage());
        }
    }
%>

<header class="header-bar">
    <a href="display_books_student.jsp?username=<%= username %>&rollno=<%= rollno %>">Display Books</a>
    <a href="Student_issue_book.jsp?username=<%= username %>&rollno=<%= rollno %>">Display Issued Books</a>
    <a href="Student_Fine.jsp?username=<%= username %>&rollno=<%= rollno %>">Fine</a>
    <a href="Logout.jsp">Logout</a>
</header>

<!--<div class="content">
    <h2>Hello, <%= username %></h2>
    <h4>Your Roll No: <%= rollno %></h4>
</div>-->

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/signin", "root", "root");

        String query = "SELECT * FROM issue WHERE rollno = ?";
        PreparedStatement pstmt = con.prepareStatement(query);
        pstmt.setString(1, rollno);
        ResultSet rs = pstmt.executeQuery();
%>
    <h2 style="text-align:center; margin-top: 20px;">Issued Books</h2>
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
            <td><%= rs.getString("rollno") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("class") %></td>
            <td><%= rs.getString("bookname") %></td>
            <td><%= rs.getString("authorname") %></td>
            <td><%= rs.getString("publishername") %></td>
            <td><%= rs.getString("dateofissue") %></td>
            <td><%= rs.getString("dateofreturn") %></td>
        </tr>
        <%
            }
            if (!hasResults) {
        %>
        <tr>
            <td colspan="8" style="text-align:center; color: #888;">No books issued yet.</td>
        </tr>
        <%
            }
            rs.close();
            pstmt.close();
            con.close();
        } catch (Exception e) {
            out.println("<p style='color:red;text-align:center;'>Error: " + e.getMessage() + "</p>");
        }
%>
    </table>


</body>
</html>
