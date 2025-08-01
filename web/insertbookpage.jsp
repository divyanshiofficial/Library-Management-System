<%-- 
    Document   : multicode
    Created on : 23-Jul-2024, 8:41:09 pm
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
        
<%!
    
            Connection con = null;
            Statement stmt;
            PreparedStatement pstmt = null;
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
    boolean check_avail(String name)
    {
        try
        {
            String str="select *from book where bookname='"+name+"'";
            stmt=con.createStatement();
            ResultSet rs=stmt.executeQuery(str);
            if(rs.next())
            {
                return true;
            }
        }
        catch(Exception e){}
        return false;
    }
    void save(String sno,String name,String author,String publisher,String noc)
    {
        try
        {
            if(!check_avail(name))
            {
                String str="insert into book values(?,?,?,?,?,?)";
                pstmt=con.prepareStatement(str);
                pstmt.setString(1, sno);
                pstmt.setString(2, name);
                pstmt.setString(3, author);
                pstmt.setString(4, publisher);
                pstmt.setString(5, noc);
                pstmt.setString(6, noc);
                
                pstmt.executeUpdate();
            }
            
        }
        catch (Exception e){}
    }
    %>
         
    <%
        String sno,name,author,publisher,noc;
        sno=request.getParameter("sno");
        name=request.getParameter("name");
        author=request.getParameter("author");
        publisher=request.getParameter("publisher");
        noc=request.getParameter("noc");
        
        con=connect();

        save(sno,name,author,publisher,noc);
        
        
    %>
    <script type="text/javascript">
        alert("Record Save....");
        window.history.back();
        form.reset();
    </script>
    </body>
</html>
