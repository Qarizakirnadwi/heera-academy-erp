<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Search Student</title>

<style>

body{
font-family: Arial;
background:#f4f6f9;
margin:0;
padding:0;
}

.container{
width:90%;
margin:auto;
margin-top:30px;
background:white;
padding:20px;
border-radius:8px;
box-shadow:0 0 10px rgba(0,0,0,0.1);
}

h2{
text-align:center;
}

.search-box{
text-align:center;
margin-bottom:20px;
}

.search-box input{
padding:8px;
width:250px;
border:1px solid #ccc;
border-radius:4px;
}

.search-box button{
padding:8px 15px;
background:#2c7be5;
color:white;
border:none;
border-radius:4px;
cursor:pointer;
}

table{
width:100%;
border-collapse:collapse;
}

th,td{
padding:10px;
border:1px solid #ddd;
text-align:center;
}

th{
background:#2c7be5;
color:white;
}

img{
border-radius:4px;
}

.view-btn{
background:#28a745;
color:white;
padding:5px 10px;
border:none;
border-radius:4px;
text-decoration:none;
}

.view-btn:hover{
background:#218838;
}

@media(max-width:768px){

table{
font-size:12px;
}

.search-box input{
width:150px;
}

}

</style>

</head>

<body>

<div class="container">

<h2>Search Student</h2>

<div class="search-box">

<form method="get" action="searchStudent.jsp">

<input type="text" name="search" placeholder="Enter Student Name or Admission No">

<button type="submit">Search</button>

</form>

</div>

<table>

<tr>

<th>Photo</th>
<th>Student ID</th>
<th>Name</th>
<th>Admission No</th>
<th>Class</th>
<th>Action</th>

</tr>

<%

String search = request.getParameter("search");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123");

PreparedStatement ps;

if(search != null && !search.trim().equals("")){

ps = con.prepareStatement(
"SELECT * FROM students WHERE full_name LIKE ? OR admission_number LIKE ?");

ps.setString(1,"%"+search+"%");
ps.setString(2,"%"+search+"%");

}else{

ps = con.prepareStatement("SELECT * FROM students");

}

ResultSet rs = ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>
<img src="../images/<%= rs.getString("photo_name") %>" width="60" height="70">
</td>

<td><%= rs.getInt("student_id") %></td>

<td><%= rs.getString("full_name") %></td>

<td><%= rs.getString("admission_number") %></td>

<td><%= rs.getString("class_id") %></td>

<td>

<a class="view-btn" href="../display.jsp?id=<%= rs.getInt("student_id") %>">

View Profile

</a>

</td>

</tr>

<%

}

con.close();

}catch(Exception e){

out.println(e);

}

%>

</table>

</div>

</body>
</html>