<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("admin") == null){
response.sendRedirect("adminLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>

<title>Classes</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
padding:40px;
}

table{
width:100%;
border-collapse:collapse;
background:white;
}

th,td{
padding:12px;
border:1px solid #ddd;
text-align:center;
}

th{
background:#2c3e50;
color:white;
}

tr:hover{
background:#f1f1f1;
}

a.button{
padding:6px 12px;
background:#3498db;
color:white;
text-decoration:none;
border-radius:4px;
}

</style>

</head>

<body>

<h2>Classes Overview</h2>

<table>

<tr>
<th>Class</th>
<th>Total Students</th>
<th>Action</th>
</tr>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy","root","Zakir@123");

Statement st = con.createStatement();

ResultSet rs = st.executeQuery(
"SELECT c.class_name, COUNT(s.student_id) as total " +
"FROM classes c " +
"LEFT JOIN students s ON c.class_id = s.class_id " +
"GROUP BY c.class_id, c.class_name");

while(rs.next()){

%>

<tr>

<td><%= rs.getString("class_name") %></td>

<td><%= rs.getInt("total") %></td>

<td>
<a class="button"
href="viewSections.jsp?class=<%= rs.getString("class_name") %>">
View Sections
</a>
</td>

</tr>

<%

}

}catch(Exception e){
out.println(e);
}

%>

</table>

</body>
</html>