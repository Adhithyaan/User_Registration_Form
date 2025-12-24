<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit Form</title>

<%@page import="Emp_Dao.UserDao,Emp_Bean.UserBean"%>

<%
String id = request.getParameter("id");
UserBean u = UserDao.getRecordById(Integer.parseInt(id));
%>
</head>
<body>
<div class="formpage">
<h1>Edit Form</h1>
<form action="edituser.jsp" method="post">
	<input type="hidden" name="id" value="<%=u.getId()%>" />
	<table class="form-table">
		<tr>
			<td>Name:</td>
			<td><input type="text" name="name" value="<%=u.getName()%>" required /></td>
		</tr>
		<tr>
			<td>Password:</td>
			<td><input type="password" name="password"
				value="<%=u.getPassword()%>"  required/></td>
		</tr>
		<tr>
			<td>Email:</td>
			<td><input type="email" name="email" value="<%=u.getEmail()%>" required /></td>
		</tr>
		<tr>
			<td>Sex:</td>
			<td><input type="radio" name="sex" value="male" <%=u.getSex().equals("male")?"checked":""%>/>Male<input
				type="radio" name="sex" value="female" <%=u.getSex().equals("female")?"checked":""%> />Female</td>
		</tr>
		<tr>
			<td>Country:</td>
			<td><select name="country">
					<option>India</option>
					<option>Pakistan</option>
					<option>Afghanistan</option>
					<option>Other</option>
			</select></td>
		</tr>
		<td>Location:</td>
			<td><input type="text" name="location" value="<%=u.getLocation()%>" required/></td>
			</tr>
		<tr>
		
		<td>Mobile:</td>
			<td><input type="text" name="mobile" value="<%=u.getMobile()%>" pattern="[0-9]{10}" maxlength="10" required title="Enter a 10-digit mobile number"/></td>
			</tr>
		<tr>
			<td colspan="2"><input type="submit" value="Edit User" class="btn" /></td>
		</tr>
	</table>
</form>
</div>
<style>


body{


     
    background: linear-gradient(135deg, #0f2a2e, #12363b);
    ;

}

.formpage{

    max-width: 450px;
    margin: 40px auto;
    padding: 30px;
    background-color:#fdf1e7;
    border-radius: 16px;
    box-shadow: 0 30px 40px rgba(0, 0, 0, 0.35);
    height: 550px;
    margin-top: 15px;
    margin-bottom:0px;

}
.formpage h1{

 font-size:30px;
 color: #1b3a3f;
 margin-left: 150px;
 text-decoration: underline;

}

.form-table {
  border-collapse: separate;
  border-spacing: 0 12px;
  margin-top:50px;
  margin-left:20px;
}

input, select {
  padding: 1px;
  width: 200px;
  
}


.btn{
 background-color: #4F83FF;   /* blue */
  color: white;
  border: none;
  padding: 8px 10px;
  font-size: 18px;
  border-radius: 4px;
  cursor: pointer;
  margin-left: 88px;
  margin-top: 40px;
}

.btn:hover {
  background-color: #3B6FF5;
  color: #ffffff;
    background-color: #c05621;
    box-shadow: 0 10px 20px rgba(192, 86, 33, 0.4);
    transform: translateY(-3px);
}

.form-table {
  border-collapse: separate;
  border-spacing: 0 12px;
  margin-top:50px;
  margin-left:20px;
}

input, select {
  padding: 9px;
  width: 200px;
  
}




</style>




</body>
</html>