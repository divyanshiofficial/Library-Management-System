<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.Calendar"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Book Issue</title>
    </head>
    <body>
<%!
    Connection con = null;
    Statement stmt;
    PreparedStatement pstmt = null;

    Connection connect() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/signin", "root", "root");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }

    boolean check_noac(String book) {
        try {
            String str = "SELECT noac FROM book WHERE bookname='" + book + "'";
            stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery(str);
            if (rs.next()) {
                return rs.getInt("noac") > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    boolean check_same_book(String roll, String book) {
        try {
            String str = "SELECT * FROM issue WHERE rollno='" + roll + "' AND bookname='" + book + "'";
            stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery(str);
            return rs.next(); // Already issued same book
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    int check_total_books(String roll) {
        int count = 0;
        try {
            String str = "SELECT * FROM issue WHERE rollno='" + roll + "'";
            stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery(str);
            while (rs.next()) {
                count++;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }

    String save(String roll, String name, String cls, String book, String author, String publisher, Date issueDate) {
        try {
            if (check_same_book(roll, book)) {
                return "exists";
            }

            int totalBooks = check_total_books(roll);
            if (totalBooks >= 3) {
                return "limit";
            }

            if (!check_noac(book)) {
                return "unavailable";
            }

            String str = "INSERT INTO issue VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            pstmt = con.prepareStatement(str);
            pstmt.setString(1, roll);
            pstmt.setString(2, name);
            pstmt.setString(3, cls);
            pstmt.setString(4, book);
            pstmt.setString(5, author);
            pstmt.setString(6, publisher);

            // Issue date
            java.sql.Date sqlIssueDate = new java.sql.Date(issueDate.getTime());
            pstmt.setDate(7, sqlIssueDate);

            // Return date = issue + 15 days
            Calendar cal = Calendar.getInstance();
            cal.setTime(issueDate);
            cal.add(Calendar.DAY_OF_MONTH, 15);
            java.sql.Date sqlReturnDate = new java.sql.Date(cal.getTimeInMillis());
            pstmt.setDate(8, sqlReturnDate);

            pstmt.executeUpdate();

            // Update noac
            String updateQuery = "UPDATE book SET noac = noac - 1 WHERE bookname = ?";
            pstmt = con.prepareStatement(updateQuery);
            pstmt.setString(1, book);
            pstmt.executeUpdate();

            return new SimpleDateFormat("yyyy-MM-dd").format(sqlReturnDate);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "error";
    }
%>

<%
    String roll = request.getParameter("roll");
    String name = request.getParameter("name");
    String cls = request.getParameter("class");
    String book = request.getParameter("book");
    String author = request.getParameter("author");
    String publisher = request.getParameter("publisher");
    String date1 = request.getParameter("date");

    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
    Date issueDate = null;
    String result = "";

    try {
        issueDate = dateFormat.parse(date1);
        con = connect();
        result = save(roll, name, cls, book, author, publisher, issueDate);
    } catch (Exception e) {
        e.printStackTrace();
        result = "error";
    }
%>

<script type="text/javascript">
    <% if ("exists".equals(result)) { %>
        alert("❌ Same book already issued. Please return first.");
    <% } else if ("limit".equals(result)) { %>
        alert("❌ Limit reached. 3 books already issued.");
    <% } else if ("unavailable".equals(result)) { %>
        alert("❌ Book not available currently.");
    <% } else if ("error".equals(result)) { %>
        alert("⚠️ Something went wrong. Try again.");
    <% } else { %>
        alert("✅ Book issued successfully. Return by: <%= result %>");
    <% } %>
    window.history.back();
</script>

</body>
</html>
