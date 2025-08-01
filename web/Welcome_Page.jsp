<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome Page</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; /* Modern font */
            background-color: #f0f8ff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            color: #333; /* Dark text color for contrast */
        }

        .container {
            background: linear-gradient(145deg, #ffffff, #e6e9ef); /* Gradient background */
            padding: 30px; /* Ample padding */
            border-radius: 15px; /* Rounded corners */
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1), 0 4px 6px rgba(0, 0, 0, 0.1); /* Subtle shadow */
            max-width: 450px; /* Maximum width */
            width: 100%;
            border: 1px solid #e0e0e0; /* Light border */
            transition: transform 0.3s ease-in-out, box-shadow 0.3s ease; /* Transition effects */
            box-sizing: border-box; /* Include padding in width calculation */
            text-align: center; /* Center text within the container */
        }

        .container:hover {
            transform: scale(1.02); /* Slightly enlarge on hover */
            box-shadow: 0 15px 25px rgba(0, 0, 0, 0.2), 0 6px 8px rgba(0, 0, 0, 0.1); /* Enhanced shadow on hover */
        }

        h1 {
            margin-bottom: 20px;
            font-size: 26px;
            color: #1f1f1f; /* Darker text color */
            font-weight: 700;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1); /* Subtle text shadow */
        }

        p {
            color: #666; /* Softer color for paragraphs */
            margin-bottom: 20px; /* Spacing below the paragraph */
        }

        .button {
            display: inline-block;
            padding: 12px 20px;
            font-size: 16px;
            color: white;
            background: linear-gradient(90deg, #007bff, #0056b3); /* Gradient button */
            text-decoration: none;
            border-radius: 10px;
            transition: background 0.3s ease, transform 0.3s ease; /* Animation for background and scale */
            box-sizing: border-box; /* Ensure padding is included in width */
            border: none; /* Remove default border */
        }

        .button:hover {
            background: linear-gradient(90deg, #0056b3, #007bff); /* Reverse gradient on hover */
            transform: scale(1.05); /* Slightly enlarge on hover */
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome to<br>Library Management System</h1><br>
        <p>We are glad to have you here. Explore and enjoy our site.</p>
        <a href="Admin_Menu.jsp" class="button">Go to Next Page</a>
    </div>
</body>
</html>
