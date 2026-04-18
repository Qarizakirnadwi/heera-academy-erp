<%@ page import="java.sql.*" %>

<%

Integer classId = (Integer)session.getAttribute("class_id");
Integer subjectId = (Integer)session.getAttribute("subject_id");

if(classId==null || subjectId==null){
response.sendRedirect("teacherLogin.jsp");
return;
}

Connection con=null;
PreparedStatement psStudents=null;
PreparedStatement psSubject=null;

ResultSet rsStudents=null;
ResultSet rsSubject=null;

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

/* Get Subject Name */

String subjectQuery="SELECT subject_name FROM subjects WHERE subject_id=?";

psSubject=con.prepareStatement(subjectQuery);
psSubject.setInt(1,subjectId);

rsSubject=psSubject.executeQuery();

String subjectName="";

if(rsSubject.next()){
subjectName=rsSubject.getString("subject_name");
}

/* Get Students */

String studentQuery="SELECT e.enrollment_id,e.roll_number,s.full_name " +
"FROM enrollments e " +
"JOIN students s ON e.student_id=s.student_id " +
"WHERE e.class_id=? " +
"ORDER BY e.roll_number";

psStudents=con.prepareStatement(studentQuery);
psStudents.setInt(1,classId);

rsStudents=psStudents.executeQuery();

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
width:80%;
margin:auto;
margin-top:40px;
background:white;
padding:30px;
border-radius:10px;
}

table{
width:100%;
border-collapse:collapse;
}

th{
background:#2c3e50;
color:white;
padding:10px;
}

td{
padding:10px;
text-align:center;
border-bottom:1px solid #ddd;
}

input{
width:70px;
padding:5px;
}

button{
margin-top:20px;
padding:10px 20px;
background:#2c3e50;
color:white;
border:none;
cursor:pointer;
}

</style>

</head>

<body>

<div class="container">

<h2>Enter Marks - <%=subjectName%></h2>

<form action="saveTeacherMarks.jsp" method="post">

<table>

<tr>
<th>Roll No</th>
<th>Student Name</th>
<th>Marks</th>
</tr>

<%

while(rsStudents.next()){

int enrollmentId = rsStudents.getInt("enrollment_id");

%>

<tr>

<td><%=rsStudents.getInt("roll_number")%></td>

<td><%=rsStudents.getString("full_name")%></td>

<td>

<input type="hidden"
name="enrollment_id"
value="<%=enrollmentId%>">

<input type="number"
name="marks_<%=enrollmentId%>"
min="0"
max="100"
required>

</td>

</tr>

<%
}
%>

</table>

<button type="submit">Save Marks</button>

</form>

</div>

</body>

</html>
