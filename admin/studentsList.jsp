<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

<title>Students List</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
margin:0;
padding:0;
}

.container{
width:85%;
margin:40px auto;
}

h2{
text-align:center;
color:#2c3e50;
margin-bottom:20px;
}

table{
width:100%;
border-collapse:collapse;
background:white;
box-shadow:0 5px 15px rgba(0,0,0,0.2);
}

th{
background:#2c3e50;
color:white;
padding:12px;
}

td{
padding:12px;
text-align:center;
border-bottom:1px solid #ddd;
}

tr:nth-child(even){
background:#f2f2f2;
}

tr:hover{
background:#ecf0f1;
}

</style>

</head>

<body>

<div class="container">

<%

String className = request.getParameter("class");
String section = request.getParameter("section");

%>

<h2>Students - <%= className %> (Section <%= section %>)</h2>

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Father Name</th>
<th>Mobile</th>
</tr>

<%

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

String sql =
"SELECT s.student_id, s.full_name, s.father_name, s.contact_number " +
"FROM students s " +
"JOIN sections sec ON s.section_id = sec.section_id " +
"JOIN classes c ON s.class_id = c.class_id " +
"WHERE c.class_name=? AND sec.section_name=?";

ps = con.prepareStatement(sql);

ps.setString(1, className);
ps.setString(2, section);

rs = ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%= rs.getInt("student_id") %></td>
<td><%= rs.getString("full_name") %></td>
<td><%= rs.getString("father_name") %></td>
<td><%= rs.getString("contact_number") %></td>

</tr>

<%
}

}catch(Exception e){
out.println(e);
}

%>

</table>

</div>

</body>
</html>