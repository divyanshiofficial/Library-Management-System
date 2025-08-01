<%-- 
    Document   : Issue_Book
    Created on : 23-Jul-2024, 10:12:43 pm
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%!
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;
            
            Connection connect() 
            {
                try 
                {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/signin", "root", "root");
                } 
                catch (Exception e) 
                {
                }
                return con;
            }

            // Logs in the user and returns the ResultSet
            ResultSet Retrieve() 
            {
                try 
                {
                    String query = "SELECT * FROM book";
                    stmt = con.createStatement();
                    rs = stmt.executeQuery(query);
                } 
                catch (SQLException e) 
                {}
                
                return rs;
            }
        %>

        <%
            con = connect();
         %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Insert Book</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 300px;
        }
        .container h1 {
            text-align: center;
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
        }
        .form-group input, .form-group textarea {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
        }
        .form-group button {
            width: 100%;
            padding: 10px;
            background-color: #5cb85c;
            border: none;
            color: white;
            font-size: 16px;
            cursor: pointer;
            border-radius: 4px;
        }
        .form-group button:hover {
            background-color: #4cae4c;
        }
    </style>
    <script>
        function updateTextbox() {
           var select = document.getElementById("books");
            var selectedOption = select.options[select.selectedIndex];
            var author = selectedOption.getAttribute("data-author");
            var publisher = selectedOption.getAttribute("data-publisher");
            document.getElementById("publisher").value = publisher;
            document.getElementById("author").value = author;
            
            
            
        }
    </script>
    
    
    
</head>
<body>
    <div class="container">
        <h1>Issue Book</h1>
        <form action="/submit_book" method="post">
            <div class="form-group">
                <label for="roll">Roll No:</label>
                <input type="text" name="roll" value=""<required>
            </div>
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" name="name" required>
            </div>
            <div class="form-group">
                <label for="class">Class:</label>
                <input type="text" name="class" required>
            </div>
            <div class="form-group">
                 <label for="book">Book Name:</label>
                 <select style="width: 300px; height: 40px;" id="books" name="book"  onchange="updateTextbox()">
                 <%
                    rs=Retrieve();
                    while (rs.next()) {
                    String id = rs.getString(1);
                    String name = rs.getString(2);
                    String author=rs.getString(3);
                    String publisher=rs.getString(4);
                    
                    out.println("<option value='" + name + "' data-author='" + author + "' data-publisher='" + publisher + "'>" + name + "</option>");
                }
                 %>
                 </select>
            </div>
            <div class="form-group">
<!--                <label for="author">Author:</label>
                <input type="text" name="author" required>-->
                    <label for="author">Author:</label>
                    <input type="text" id="author" name="author" readonly>
            </div>
            <div class="form-group">
                <label for="publisher">Publisher:</label>
                <input type="text" name="publisher" id="publisher" readonly>
            </div>
            <div class="form-group">
<!--                <label for="doi">Date of Issue:</label>
                <input type="text" name="doi" required>-->
                    <label for="date">Date of Issue:</label>
                    <input type="date" id="date" name="date">
            </div>
            <div class="form-group">
                <button type="submit" formaction="issuebookpage.jsp">Issue Book</button>
            </div>
        </form>
    </div>
</body>
</html>
