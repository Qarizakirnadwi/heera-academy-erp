<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

<title>View Students</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
margin:0;
padding:0;
}

.container{
width:80%;
margin:40px auto;
}

h2{
text-align:center;
margin-bottom:20px;
color:#2c3e50;
}

table{
width:100%;
border-collapse:collapse;
background:white;
box-shadow:0 5px 15px rgba(0,0,0,0.2);
}

th{
background:#34495e;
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

.view-btn{
background:#3498db;
color:white;
padding:6px 12px;
text-decoration:none;
border-radius:4px;
}

.view-btn:hover{
background:#2980b9;
}

</style>

</head>

<body>

<div class="container">

<h2>Students by Class & Section</h2>

<table>

<tr>
<th>Class</th>
<th>Section</th>
<th>Total Students</th>
<th>Action</th>
</tr>

<%

Connection con = null;
Statement st = null;
ResultSet rs = null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

st = con.createStatement();

rs = st.executeQuery(

"SELECT c.class_name, sec.section_name, COUNT(s.student_id) AS total " +
"FROM sections sec " +
"JOIN classes c ON sec.class_id = c.class_id " +
"LEFT JOIN students s ON sec.section_id = s.section_id " +
"GROUP BY c.class_id, c.class_name, sec.section_name " +
"ORDER BY c.class_id"

);

while(rs.next()){

String className = rs.getString("class_name");
String section = rs.getString("section_name");

%>

<tr>

<td><%= className %></td>
<td><%= section %></td>
<td><%= rs.getInt("total") %></td>

<td>

<a class="view-btn"
href="studentsList.jsp?class=<%= className %>&section=<%= section %>">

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

</div>

</body>
</html>