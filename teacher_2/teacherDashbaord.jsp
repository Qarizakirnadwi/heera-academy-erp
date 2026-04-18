<%@ page import="java.sql.*" %>

<%

String teacherName=(String)session.getAttribute("teacher_name");
Integer classId=(Integer)session.getAttribute("class_id");
Integer subjectId=(Integer)session.getAttribute("subject_id");

if(teacherName==null){
response.sendRedirect("teacherLogin.jsp");
return;
}

Connection con=null;
PreparedStatement psClass=null;
PreparedStatement psSubject=null;

ResultSet rsClass=null;
ResultSet rsSubject=null;

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

/* Class Name */

String classQuery="SELECT class_name,section FROM classes WHERE class_id=?";

psClass=con.prepareStatement(classQuery);
if(classId != null){
psClass.setInt(1,classId);
}

rsClass=psClass.executeQuery();

String className="";
String section="";

if(rsClass.next()){
className=rsClass.getString("class_name");
section=rsClass.getString("section");
}

/* Subject Name */

String subjectQuery="SELECT subject_name FROM subjects WHERE subject_id=?";

psSubject=con.prepareStatement(subjectQuery);
if(subjectId != null){
psSubject.setInt(1,subjectId);
}

rsSubject=psSubject.executeQuery();

String subjectName="";

if(rsSubject.next()){
subjectName=rsSubject.getString("subject_name");
}

if(rsClass!=null) rsClass.close();
if(rsSubject!=null) rsSubject.close();
if(psClass!=null) psClass.close();
if(psSubject!=null) psSubject.close();
if(con!=null) con.close();
%>

<html>

<head>

<title>Teacher Dashboard</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
}

.container{
width:70%;
margin:auto;
margin-top:60px;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0px 0px 10px #ccc;
}

h2{
color:#2c3e50;
}

.info{
margin-top:20px;
padding:15px;
background:#ecf0f1;
border-radius:5px;
}

a{
display:block;
margin-top:20px;
text-decoration:none;
background:#2c3e50;
color:white;
padding:10px;
width:200px;
text-align:center;
border-radius:5px;
}

</style>

</head>

<body>

<div class="container">

<h2>Welcome <%=teacherName%></h2>

<div class="info">

<p><b>Class:</b> <%=className%> - <%=section%></p>

<p><b>Subject:</b> <%=subjectName%></p>

</div>

<a href="enterTeacherMarks.jsp">Enter Marks</a>

<a href="logout.jsp">Logout</a>

</div>

</body>

</html>
