<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Menu</title>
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

        .footer {
            background-color: transparent;
            color: #333;
            text-align: center;
            /*padding: 20px 10px;*/
            width: 100%;
            /*border-top: 1px solid #e0e0e0;*/
            position: relative;
        }

        .footer img {
            max-width: 100%;
            height: auto;
            /*margin-top: 10px;*/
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
    <header class="header-bar">
        <a href="Insert_Book.jsp">Insert Book</a>
        <a href="Issue_Book.jsp">Issue Book</a>
        <a href="RollNo.jsp">Return Book</a>
        <a href="Display_Books.jsp">Display Books</a>
        <a href="Display_Issued_Books.jsp">Display Issued Books</a>
        <a href="Fine.jsp">Fine</a>
        <a href="Logout.jsp">Logout</a>
    </header>
    <div class="content">
        <h1>Welcome to the Student Portal</h1>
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
