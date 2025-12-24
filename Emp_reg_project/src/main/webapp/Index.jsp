<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Main Page</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" 
          rel="stylesheet">
</head>
<body>
<style>


* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Poppins", "Segoe UI", sans-serif;
}

body {
    height: 100vh;
    background: linear-gradient(135deg, #0f2a2e, #12363b);
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    width: 420px;
    background-color: #fdf1e7;
    padding: 45px 35px;
    border-radius: 16px;
    box-shadow: 0 30px 40px rgba(0, 0, 0, 0.35);
    text-align: center;
    position: relative;
}


.container::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 6px;
    background: linear-gradient(to right, #d4af37, #f3d27a);
    border-radius: 16px 16px 0 0;
}

.title h1 {
    font-size: 33px;
    color: #1b3a3f;
    margin-bottom: 45px;
    letter-spacing: 1px;
    text-decoration: underline;
}


.links {
    display: flex;
    flex-direction: column;
    gap: 25px;
}

.links a {
    color: #c05621;
    font-size: 25px;
    text-decoration: none;
    font-weight: 700;
    padding: 12px;
    border-radius: 8px;
    transition: all 0.35s ease;
}

.links a:hover {
    color: #ffffff;
    background-color: #c05621;
    box-shadow: 0 10px 20px rgba(192, 86, 33, 0.4);
    transform: translateY(-3px);
}



</style>

<div class = "container" >
<div class="title">
<h1 >User Registration</h1>  
</div>
<div style=" margin-top:80px"; class="links">
<a href="Add_userForm.jsp">1.Add User</a>  
<a href="ViewUserpage.jsp">2.View Users</a>  
</div>
</div>
</body>
</html>