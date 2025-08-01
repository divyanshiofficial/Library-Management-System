<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.io.IOException" %>
<%@ page import="java.util.Date" %>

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
    con = connect();

    String rollNo = request.getParameter("roll");
    String bookName = request.getParameter("book");
    String returnedDateStr = request.getParameter("date"); // Actual return date
    String dueDateStr = request.getParameter("dor");       // Due date (date of return)
    String fineStr = request.getParameter("fine");

    java.sql.Date returnedDateSQL = null;
    java.sql.Date dueDateSQL = null;
    int fine = 0;

    try {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date returnedDateUtil = sdf.parse(returnedDateStr);
        Date dueDateUtil = sdf.parse(dueDateStr);

        returnedDateSQL = new java.sql.Date(returnedDateUtil.getTime());
        dueDateSQL = new java.sql.Date(dueDateUtil.getTime());

        fine = Integer.parseInt(fineStr);
    } catch (Exception e) {
        out.println("<h3 style='color:red;'>❌ Error parsing date/fine: " + e.getMessage() + "</h3>");
    }

    try {
        // Update book availability
        String updateBook = "UPDATE book SET noac = noac + 1 WHERE bookname = ?";
        pstmt = con.prepareStatement(updateBook);
        pstmt.setString(1, bookName);
        int updated = pstmt.executeUpdate();

        // Insert into fine table if applicable
        if (fine > 0) {
            String insertFine = "INSERT INTO fine (rollno, bookname, dateofreturn, returneddate, fine) VALUES (?, ?, ?, ?, ?)";
            pstmt = con.prepareStatement(insertFine);
            pstmt.setString(1, rollNo);
            pstmt.setString(2, bookName);
            pstmt.setDate(3, dueDateSQL);       // Correct date of return
            pstmt.setDate(4, returnedDateSQL);  // Actual return date
            pstmt.setInt(5, fine);
            pstmt.executeUpdate();
        }

        // Delete from issue table
        String deleteIssue = "DELETE FROM issue WHERE rollno = ? AND bookname = ?";
        pstmt = con.prepareStatement(deleteIssue);
        pstmt.setString(1, rollNo);
        pstmt.setString(2, bookName);
        int deleted = pstmt.executeUpdate();

        // Confirmation message
        if (updated > 0 && deleted > 0) {
            out.println("<h3 style='color:green;'>✅ Book returned successfully.</h3>");
            if (fine > 0) {
                out.println("<h4 style='color:orange;'>⚠ Fine of ₹" + fine + " has been recorded.</h4>");
            }
        } else {
            out.println("<h3 style='color:red;'>❌ Failed to return book. Check issue details.</h3>");
        }

    } catch (Exception e) {
        out.println("<h3 style='color:red;'>❌ Error during DB operation: " + e.getMessage() + "</h3>");
    } finally {
        try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
%>
