<%-- 
    Document   : Code
    Created on : 22-Jul-2024, 8:19:05 pm
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
        <%!
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;
            String name = "", password = "";

            // Establishes a connection to the database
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
            ResultSet login(String name,String password) 
            {
                try 
                {
                    String query = "SELECT * FROM student WHERE name = '"+name+"' AND password = '"+password+"'";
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
            ResultSet rs = null;
            

            String selectedOption = request.getParameter("option");

            if (selectedOption.equals("Option1")) 
            {
                if(request.getParameter("login-name").equals("abc") && request.getParameter("login-password").equals("123"))
                {
                    try
                    {
                        response.sendRedirect("Welcome_Page.jsp");
                    }
                    catch(Exception e){}
                }
                else
                {
                    %>
                        <script type="text/javascript">
                            alert("Invalid UserName and Password");
                             window.history.back();
                        </script>
                    <%
                }
            } 
            else 
            {
                try 
                {
                    String loginName = request.getParameter("login-name");
                    String loginPassword = request.getParameter("login-password");
                    rs = login(loginName, loginPassword);
                    if (rs.next()) 
                    {
                        response.sendRedirect("Student_Menu.jsp?username=" +loginName);
                    } 
                    else
                    {
                        %>
                            <script type="text/javascript">
                                alert("Invalid UserName and Password");
                                 window.history.back();
                            </script>
                        <%
                    }
                } 
                catch (Exception e) 
                {} 
            }
        %>
    </body>
</html>

