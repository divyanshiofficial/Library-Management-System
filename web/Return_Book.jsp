<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.text.SimpleDateFormat, java.util.Date" %>
<%!
    String roll = "";
    String name = "";
    String cls = "";
    Connection con = null;
    Statement stmt = null;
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

    ResultSet Retrieve() {
        try {
            String query = "SELECT * FROM issue";
            stmt = con.createStatement();
            rs = stmt.executeQuery(query);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rs;
    }

    void Retrieve1() {
        try {
            String query = "SELECT * FROM issue WHERE rollno='" + roll + "'";
            stmt = con.createStatement();
            rs = stmt.executeQuery(query);
            if (rs.next()) {
                name = rs.getString(2);
                cls = rs.getString(3);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    String formatDate(Date date) {
        SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
        return sdf.format(date);
    }
%>

<%
    con = connect();
    roll = request.getParameter("name");
    Retrieve1();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Return Book</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
        .form-group input,
        .form-group select {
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
            var dor = selectedOption.getAttribute("data-dateofreturn");
            document.getElementById("dor").value = dor;
            calculateFine();
        }

        function calculateFine() {
            var dor = document.getElementById("dor").value;
            var currentDateValue = document.getElementById("date").value;
            var fine = 0;

            if (dor && currentDateValue) {
                var returnDate = parseDate(dor);
                var currentDate = new Date(currentDateValue);
                var diff = currentDate.getTime() - returnDate.getTime();
                var daysOverdue = Math.floor(diff / (1000 * 60 * 60 * 24));
                fine = daysOverdue > 0 ? daysOverdue * 10 : 0;
            }

            document.getElementById("fine").value = fine;
        }

        function parseDate(dateString) {
            var parts = dateString.split('-');
            var day = parseInt(parts[0], 10);
            var month = parseInt(parts[1], 10) - 1;
            var year = parseInt(parts[2], 10);
            return new Date(year, month, day);
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Return Book</h1>
        <form action="/submit_book" method="post">
            <div class="form-group">
                <label for="roll">Roll No:</label>
                <input type="text" name="roll" value="<%= roll %>" readonly required>
            </div>
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" name="name" value="<%= name %>" readonly required>
            </div>
            <div class="form-group">
                <label for="class">Class:</label>
                <input type="text" name="class" value="<%= cls %>" readonly required>
            </div>
            <div class="form-group">
                <label for="book">Book Name:</label>
                <select id="books" name="book" onchange="updateTextbox()" required>
                    <%
                        rs = Retrieve();
                        while (rs.next()) {
                            String bookName = rs.getString(4); // Column 4: book name
                            Date dorDate = rs.getDate(8); // Column 8: return date
                            String dor = formatDate(dorDate);
                    %>
                        <option value="<%= bookName %>" data-dateofreturn="<%= dor %>"><%= bookName %></option>
                    <%
                        }
                    %>
                </select>
            </div>
            <div class="form-group">
                <label for="dor">Date of Return:</label>
                <input type="text" name="dor" id="dor" readonly required>
            </div>
            <div class="form-group">
                <label for="date">Current Date:</label>
                <input type="date" id="date" name="date" onchange="calculateFine()" required>
            </div>
            <div class="form-group">
                <label for="fine">Fine:</label>
                <input type="text" name="fine" id="fine" readonly>
            </div>
            <div class="form-group">
                <button type="submit" formaction="returnbookpage.jsp">Save</button>
            </div>
        </form>
    </div>
</body>
</html>
