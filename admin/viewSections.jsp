<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("admin") == null){
response.sendRedirect("adminLogin.jsp");
}

String className = request.getParameter("class");
%>

<!DOCTYPE html>
<html>
<head>

<title>Sections</title>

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
background:#27ae60;
color:white;
text-decoration:none;
border-radius:4px;
}

</style>

</head>

<body>

<h2>Sections of Class <%= className %></h2>

<table>

<tr>
<th>Section</th>
<th>Total Students</th>
<th>Action</th>
</tr>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy","root","Zakir@123");

PreparedStatement ps = con.prepareStatement(

"SELECT sec.section_name, COUNT(s.student_id) AS total_students " +
"FROM sections sec " +
"JOIN classes c ON sec.class_id = c.class_id " +
"LEFT JOIN students s ON sec.section_id = s.section_id AND s.class_id = sec.class_id " +
"WHERE c.class_name = ? " +
"GROUP BY sec.section_id, sec.section_name"

);

ps.setString(1, className);

ResultSet rs = ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%= rs.getString("section_name") %></td>

<td><%= rs.getInt("total_students") %></td>

<td>

<a class="button"
href="viewStudents.jsp?class=<%= className %>&section=<%= rs.getString("section_name") %>">

View Students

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