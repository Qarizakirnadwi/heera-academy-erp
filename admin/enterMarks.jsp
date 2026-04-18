<%@ page import="java.sql.*" %>

<%

Connection con=null;

PreparedStatement ps1=null;
PreparedStatement ps2=null;
PreparedStatement ps3=null;

ResultSet rs1=null;
ResultSet rs2=null;
ResultSet rs3=null;

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

/* Students Dropdown */

String studentQuery = "SELECT e.enrollment_id, e.roll_number, s.full_name, c.class_name, c.section " +
"FROM enrollments e " +
"JOIN students s ON e.student_id = s.student_id " +
"JOIN classes c ON e.class_id = c.class_id";

ps1=con.prepareStatement(studentQuery);

rs1=ps1.executeQuery();

/* Subjects Dropdown */

ps2=con.prepareStatement("SELECT subject_id,subject_name FROM subjects");

rs2=ps2.executeQuery();

/* Exams Dropdown */

ps3=con.prepareStatement("SELECT exam_id,exam_name FROM exams");

rs3=ps3.executeQuery();

%>

<html>

<head>

<title>Enter Marks</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
}

.container{
width:500px;
margin:auto;
margin-top:50px;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px rgba(0,0,0,0.1);
}

input,select{
width:100%;
padding:10px;
margin-top:10px;
margin-bottom:20px;
}

button{
padding:12px 20px;
background:#2c3e50;
color:white;
border:none;
cursor:pointer;
width:100%;
}

</style>

</head>

<body>

<div class="container">

<h2>Enter Student Marks</h2>

<form action="saveMarks.jsp" method="post">

<label>Select Student</label>

<select name="enrollment_id" required>

<option value="">-- Select Student --</option>

<%
while(rs1.next()){
%>

<option value="<%=rs1.getInt("enrollment_id")%>">

<%=rs1.getInt("roll_number")%> - <%=rs1.getString("full_name")%> - <%=rs1.getString("class_name")%> - <%=rs1.getString("section")%>

</option>

<%
}
%>

</select>

<label>Select Subject</label>

<select name="subject_id" required>

<option value="">-- Select Subject --</option>

<%
while(rs2.next()){
%>

<option value="<%=rs2.getInt("subject_id")%>">

<%=rs2.getString("subject_name")%>

</option>

<%
}
%>

</select>

<label>Select Exam</label>

<select name="exam_id" required>

<option value="">-- Select Exam --</option>

<%
while(rs3.next()){
%>

<option value="<%=rs3.getInt("exam_id")%>">

<%=rs3.getString("exam_name")%>

</option>

<%
}
%>

</select>

<label>Marks Obtained</label>

<input type="number" name="marks_obtained" required>

<input type="hidden" name="total_marks" value="100">

<button type="submit">Save Marks</button>

</form>

</div>

</body>

</html>
