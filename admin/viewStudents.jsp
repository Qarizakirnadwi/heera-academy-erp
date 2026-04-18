<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("admin") == null){
response.sendRedirect("adminLogin.jsp");
}

String className = request.getParameter("class");
String sectionName = request.getParameter("section");
%>

<!DOCTYPE html>
<html>
<head>

<title>Students</title>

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

</style>

</head>

<body>

<h2>Students - Class <%= className %> Section <%= sectionName %></h2>

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Admission No</th>
<th>Class</th>
</tr>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy","root","Zakir@123");

PreparedStatement ps = con.prepareStatement(

"SELECT s.student_id, s.full_name, s.admission_number, c.class_name " +
"FROM students s " +
"JOIN sections sec ON s.section_id = sec.section_id AND s.class_id = sec.class_id " +
"JOIN classes c ON s.class_id = c.class_id " +
"WHERE c.class_name=? AND sec.section_name=?"

);

ps.setString(1, className);
ps.setString(2, sectionName);

ResultSet rs = ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%= rs.getInt("student_id") %></td>

<td><%= rs.getString("full_name") %></td>

<td><%= rs.getString("admission_number") %></td>

<td><%= rs.getString("class_name") %></td>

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