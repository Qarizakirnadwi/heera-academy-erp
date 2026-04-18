<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>

<%
Integer teacherId = (Integer) session.getAttribute("teacher_id");

if (teacherId == null) {
    response.sendRedirect("teacher_login.html");
}

String teacherName = "";
String email = "";
String photo = "images/teachers/default.png";

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Teacher Dashboard</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
body{
    margin:0;
    font-family:'Poppins', sans-serif;
    background:#f4f6f9;
}

/* Sidebar */
.sidebar{
    width:240px;
    height:100vh;
    background:#2d89ef;
    position:fixed;
    color:white;
}

.sidebar h2{
    text-align:center;
    padding:20px;
}

.sidebar a{
    display:block;
    color:white;
    padding:15px 20px;
    text-decoration:none;
}

.sidebar a:hover{
    background:#1b5fbf;
}

/* Main */
.main{
    margin-left:240px;
    padding:30px;
}

/* Profile Section */
.profile{
    display:flex;
    align-items:center;
    gap:30px;
    background:white;
    padding:25px;
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.1);
}

.profile img{
    width:280px;
    height:280px;
    border-radius:10%;
    border:5px solid #2d89ef;
}

.profile-info h1{
    margin:0;
    font-size:28px;
    font-weight:700;
}

.profile-info p{
    margin:5px 0;
    color:#555;
}

/* Table */
.table-box{
    margin-top:10px;
    background:rgba(49, 157, 3, 0.794);
    padding:20px;
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.1);
}

table{
    width:100%;
    border-collapse:collapse;
}

th, td{
    padding:12px;
    border-bottom:1px solid #ddd;
    text-align:center;
}

th{
    background:#1b1800;
    color:white;
}

.btn{
    padding:8px 15px;
    background:#2d89ef;
    color:white;
    text-decoration:none;
    border-radius:5px;
}

.btn:hover{
    background:#1b5fbf;
}
</style>
</head>

<body>

    
<div class="sidebar">
    <h2>Teacher</h2>
    <a href="#">Dashboard</a>
    <a href="#">Enter Marks</a>
    <a href="/heera-academy-erp/teacherLogout">Logout</a>
</div>

<div class="main">

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/heera_academy",
        "root",
        "Zakir@123"
    );

    ps = con.prepareStatement("SELECT * FROM teachers WHERE teacher_id=?");
    ps.setInt(1, teacherId);
    rs = ps.executeQuery();

    if(rs.next()){
        teacherName = rs.getString("full_name");
        email = rs.getString("email");
        photo = rs.getString("photo");
    }
%>

<!-- PROFILE -->
<div class="profile">
    <img src="<%= request.getContextPath() + "/" + photo %>">
    <div class="profile-info">
        <h1><%= teacherName %></h1>
        <p><i class="fas fa-envelope"></i> <%= email %></p>
    </div>
</div>

<!-- TABLE -->
<div class="table-box">

<h2>Your Assignments</h2>

<table>
<tr>
<th>Class</th>
<th>Section</th>
<th>Subject</th>
<th>Action</th>
</tr>

<%
PreparedStatement ps2 = con.prepareStatement(
"SELECT ta.class_id, ta.section_id, sec.section_name, ta.subject_id, s.subject_name " +
    "FROM teacher_assignments ta " +
    "JOIN subjects s ON ta.subject_id = s.subject_id " +
    "JOIN sections sec ON ta.section_id = sec.section_id " +
    "WHERE ta.teacher_id=?"
);

ps2.setInt(1, teacherId);
ResultSet rs2 = ps2.executeQuery();

while(rs2.next()){
%>

<tr>
<td><%= rs2.getInt("class_id") %></td>
<td><%= rs2.getString("section_name") %></td>
<td><%= rs2.getString("subject_name") %></td>

<td>
<a href="<%=request.getContextPath()%>/teacher/enter_marks.jsp?class_id=<%=rs2.getInt("class_id")%>&section_id=<%=rs2.getInt("section_id")%>&subject_id=<%=rs2.getInt("subject_id")%>" 
style="background:#28a745; color:white; padding:6px 12px; border-radius:6px; text-decoration:none;">
    Enter Marks
</a>
</td>

</tr>

<%
}
rs2.close();
ps2.close();
con.close();

}catch(Exception e){
    out.println(e);
}
%>

</table>

</div>

</div>

</body>
</html>