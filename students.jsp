<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>All Students</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
padding:20px;
}

h2{
text-align:center;
margin-bottom:20px;
}

table{
width:100%;
border-collapse:collapse;
background:white;
}

th,td{
padding:10px;
border:1px solid #ddd;
text-align:left;
}

th{
background:#2c3e50;
color:white;
}

tr:hover{
background:#f6ecb7;
cursor: pointer;
}

</style>

</head>

<body>

<h2>All Students</h2>

<table>

<tr>

<th>ID</th>
<th>Admission No</th>
<th>Name</th>
<th>Father</th>
<th>Gender</th>
<th>DOB</th>
<th>Class</th>
<th>Contact</th>
<th>District</th>
<th>Photo</th>
<th>View Profile</th>
</tr>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

Statement st = con.createStatement();

ResultSet rs = st.executeQuery(
"SELECT s.*, c.class_name " +
"FROM students s " +
"LEFT JOIN classes c ON s.class_id = c.class_id"
);

while(rs.next()){

%>

<tr>

<td><%= rs.getInt("student_id") %></td>

<td><%= rs.getString("admission_number") %></td>

<td><%= rs.getString("full_name") %></td>

<td><%= rs.getString("father_name") %></td>

<td><%= rs.getString("gender") %></td>

<td><%= rs.getDate("dob") %></td>

<td><%= rs.getString("class_id") %></td>

<td><%= rs.getString("mother_contact") %></td>

<td><%= rs.getString("district") %></td>
<td>
<img src="images/<%= rs.getString("photo_name") %>" width="60" height="60" style="border-radius:5px;">
</td>
<td>
<a href="display.jsp?id=<%= rs.getInt("student_id") %>">
<button style="background:#2c7be5;color:white;border:none;padding:10px;border-radius:4px; cursor: pointer;">
View Profile
</button>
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

</body>
</html>