<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>View user page</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body>
	<%@page import="Emp_Dao.UserDao,Emp_Bean.*,java.util.*"%>
	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

   <div class="header">
	<h1>USERS LIST</h1>
	<a href="Add_userForm.jsp" class="btn btn-primary" style="margin-left:1030px; width:150px; margin-bottom:10px">Add User</a><br/>
	
	
	</div>

	<%
	List<UserBean> list = UserDao.getAllRecords();
	request.setAttribute("list", list);
	%>
  <div class="table-container">
	<table border="1" width="90%">
		<tr>
			<th>Id</th>
			<th>Name</th>
			<th>Password</th>
			<th>Email</th>
			<th>Sex</th>
			<th>Country</th>
			<th>Location</th>
			<th>Mobile</th>
			<th>Edit</th>
			<th>Delete</th>
			
		</tr>
		<c:forEach items="${list}" var="u">
			<tr>
				<td>${u.getId()}</td>
				<td>${u.getName()}</td>
				<td>${u.getPassword()}</td>
				<td>${u.getEmail()}</td>
				<td>${u.getSex()}</td>
				<td>${u.getCountry()}</td>
				<td>${u.getLocation()}</td>
				<td>${u.getMobile()}</td>
		
				<td><a href="editform.jsp?id=${u.getId()}" class="edit">Edit</a></td>
				<td><a href="deleteuser.jsp?id=${u.getId()}" class="delete">Delete</a></td>
			</tr>
		</c:forEach>
	</table>
	
	</div>
	
	
	
	
	
	
	
	
	<style>
	
	
	
	
	* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Poppins", "Segoe UI", sans-serif;
}

/* Page background */
body {
    background: linear-gradient(135deg, #0f2a2e, #12363b);
    min-height: 100vh;
    padding: 30px;
}


.header {
    background-color: #1b3a3f;
    color: #fdf1e7;
    padding: 25px 40px;
    border-radius: 14px;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
    box-shadow: 0 20px 25px rgba(0, 0, 0, 0.35);
}

.header h1 {
    letter-spacing: 2px;
    font-size: 33px;
    text-decoration: underline;
}


.add-btn {
    background: linear-gradient(135deg, #d4af37, #f3d27a);
    color: #1b3a3f;
    padding: 12px 22px;
    border-radius: 10px;
    text-decoration: none;
    font-weight: 600;
    transition: 0.3s ease;
}

.add-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 15px rgba(212, 175, 55, 0.4);
}


.table-container {
    background-color: #fdf1e7;
    border-radius: 14px;
    overflow: hidden;
    box-shadow: 0 15px 30px rgba(0, 0, 0, 0.35);
}


table {
    width: 100%;
    border-collapse: collapse;
}


thead {
    background-color: #e7d9c9;
}

th {
    padding: 15px;
    text-align: left;
    font-size: 19px;
    color: #1b3a3f;
}


td {
    padding: 14px;
    font-size: 16px;
    color: #333;
}

tbody tr:nth-child(even) {
    background-color: #f7eadc;
}


tbody tr:hover {
    background-color: #f0dfc9;
}


.edit {
    color: #0f5c5c;
    font-weight: 600;
    text-decoration: none;
}

.edit:hover {
    text-decoration: underline;
}


.delete {
    color: #c05621;
    font-weight: 600;
    text-decoration: none;
}

.delete:hover {
    text-decoration: underline;
}
	
	
	
	</style>
	
	
	
	
</body>
</html>