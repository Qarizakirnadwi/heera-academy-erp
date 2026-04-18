<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("admin") == null){
response.sendRedirect("adminLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Assign Section</title>

<style>

body{
font-family: Arial;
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

select{
padding:5px;
}

button{
padding:6px 12px;
background:#27ae60;
color:white;
border:none;
cursor:pointer;
}

button:hover{
background:#219150;
}

</style>

</head>

<body>

<h2>Assign Section to Students</h2>

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Class</th>
<th>Assign Section</th>
</tr>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy","root","Zakir@123");

Statement st = con.createStatement();

ResultSet rs = st.executeQuery("SELECT * FROM students WHERE section_id IS NULL");

while(rs.next()){

%>

<tr>

<td><%= rs.getInt("student_id") %></td>

<td><%= rs.getString("full_name") %></td>

<td>Class <%= rs.getInt("class_id") %></td>

<td>

<form action="../AssignSectionServlet" method="post">

<input type="hidden" name="student_id" value="<%= rs.getInt("student_id") %>">

<select name="section_id">

<%

PreparedStatement ps2 = con.prepareStatement(
"SELECT * FROM sections WHERE class_id=?"
);

ps2.setInt(1, rs.getInt("class_id"));

ResultSet rs2 = ps2.executeQuery();

while(rs2.next()){

%>

<option value="<%= rs2.getInt("section_id") %>">
<%= rs2.getString("section_name") %>
</option>

<%

}

%>

</select>

<button type="submit">Assign</button>

</form>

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