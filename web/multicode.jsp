<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%!
            Connection con = null;
            Statement stmt = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;

            // Establishes a connection to the database
            Connection connect() {
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/signin", "root", "root");
                } catch (Exception e) {
                    e.printStackTrace();
                }
                return con;
            }

            boolean checkName(String name) {
                boolean exists = false;
                try {
                    String str = "SELECT * FROM student WHERE name = ?";
                    pstmt = con.prepareStatement(str);
                    pstmt.setString(1, name);
                    rs = pstmt.executeQuery();
                    if (rs.next()) {
                        exists = true;
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (pstmt != null) pstmt.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
                return exists;
            }

            void save(String roll, String name, String email, String pass, String cls, String address, String contact) {
                try {
                    if (checkName(name)) {
                        // Record already exists, do not save
                        return;
                    } else {
                        String str = "INSERT INTO student VALUES (?, ?, ?, ?, ?, ?, ?)";
                        pstmt = con.prepareStatement(str);
                        pstmt.setString(1, roll);
                        pstmt.setString(2, name);
                        pstmt.setString(3, email);
                        pstmt.setString(4, pass);
                        pstmt.setString(5, cls);
                        pstmt.setString(6, address);
                        pstmt.setString(7, contact);
                        pstmt.executeUpdate();
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    try {
                        if (pstmt != null) pstmt.close();
                        if (con != null) con.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            }
    %>
    
    <%
        String roll = request.getParameter("signup-rollno");
        String name = request.getParameter("signup-name");
        String email = request.getParameter("signup-email");
        String pass = request.getParameter("signup-password");
        String cls = request.getParameter("signup-class");
        String address = request.getParameter("signup-address");
        String contact = request.getParameter("signup-contactno");
        
        con = connect();
        
        if (checkName(name)) {
            %>
            <script type="text/javascript">
                alert("Record Already Exists");
                window.location.href = "Login_Page.jsp";
            </script>
            <%
        } else {

            save(roll, name, email, pass, cls, address, contact);
            %>
            <script type="text/javascript">
                alert("Record Saved.");
                window.location.href = "Login_Page.jsp";
            </script>
            <%
        }
    %>
    </body>
</html>
