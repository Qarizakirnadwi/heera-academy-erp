<%@ page import="java.sql.*" %>

<%
String id = request.getParameter("id");

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/heera_academy", "root", "Zakir@123");

PreparedStatement ps = con.prepareStatement(
"SELECT s.*, c.class_name, sec.section_name " +
"FROM students s " +
"LEFT JOIN classes c ON s.class_id = c.class_id " +
"LEFT JOIN sections sec ON s.section_id = sec.section_id " +
"WHERE s.student_id=?"
);

ps.setString(1, id);

ResultSet rs = ps.executeQuery();

if(rs.next()){
%>

<!DOCTYPE html>
<html>
<head>
<title>Admission Form</title>

<style>
body {
    font-family: Arial;
    background: #f5f5f5;
}
.form-box {
    width: 750px;
    margin: 20px auto;
    border: 2px solid black;
    padding: 20px;
    background: white;
}
.header {
    text-align: center;
}
.photo {
    float: right;
    border: 1px solid black;
}
p {
    font-size: 15px;
    margin: 5px 0;
}
.section {
    margin-top: 15px;
    border-top: 1px solid #000;
    padding-top: 10px;
}
@media print {
    button {
        display: none;
    }
}
</style>

</head>

<body>

<div class="form-box">

<div class="header">
    <h2>HEERA ACADEMY</h2>
    <h3>Admission Form</h3>
</div>

<img src="images/<%= rs.getString("photo_name") %>" width="120" height="140" class="photo">

<div class="section">
<p><b>Student ID:</b> <%= rs.getString("student_id") %></p>
<p><b>Admission No:</b> <%= rs.getString("admission_number") %></p>
<p><b>Full Name:</b> <%= rs.getString("full_name") %></p>
<p><b>Gender:</b> <%= rs.getString("gender") %></p>
<p><b>DOB:</b> <%= rs.getString("dob") %></p>
<p><b>Age:</b> <%= rs.getString("age") %></p>
<p><b>Blood Group:</b> <%= rs.getString("blood_group") %></p>
</div>

<div class="section">
<p><b>Father Name:</b> <%= rs.getString("father_name") %></p>
<p><b>Father Occupation:</b> <%= rs.getString("father_occupation") %></p>
<p><b>Father Income:</b> <%= rs.getString("father_income") %></p>

<p><b>Mother Name:</b> <%= rs.getString("mother_name") %></p>
<p><b>Mother Contact:</b> <%= rs.getString("mother_contact") %></p>
</div>

<div class="section">
<p><b>Class:</b> <%= rs.getString("class_name") %></p>
<p><b>Section:</b> <%= rs.getString("section_name") %></p>
</div>

<div class="section">
<p><b>Address:</b> 
<%= rs.getString("village") %>, 
<%= rs.getString("post_office") %>, 
<%= rs.getString("district") %>, 
<%= rs.getString("state") %> - 
<%= rs.getString("pin_code") %>
</p>

<p><b>WhatsApp:</b> <%= rs.getString("whatsapp_number") %></p>
</div>

<br><br>

<p><b>Student Signature:</b> _______________________</p>

</div>

<br>

<center>
<button onclick="window.print()">Print / Download</button>
</center>

</body>
</html>

<%
} else {
%>

<h2>No Record Found</h2>

<%
}
%>