<%@ page import="java.sql.*" %>

<%
String classId = request.getParameter("class_id");
String sectionId = request.getParameter("section_id");
String subjectId = request.getParameter("subject_id");

if(classId == null || sectionId == null || subjectId == null){
    out.println("<h3 style='color:red'>Invalid Access ❌</h3>");
    return;
}

String sectionName = "";
String subjectName = "";
%>



<%
Integer teacherId = (Integer) session.getAttribute("teacher_id");

if(teacherId == null){
    response.sendRedirect("teacher/teacher_login.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Enter Marks</title>

<style>
body{
    font-family:Arial;
    background:#f4f6f9;
    padding:20px;
}

.container{
    width:900px;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:12px;
    box-shadow:0 8px 20px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    margin-bottom:20px;
}

label{
    font-weight:bold;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:15px;
}

th{
    background:#2d89ef;
    color:white;
}

th,td{
    padding:10px;
    border:1px solid #ccc;
    text-align:center;
}

input[type="number"]{
    width:80px;
    padding:5px;
    border-radius:5px;
    border:1px solid #ccc;
}

select{
    padding:8px;
    margin-bottom:15px;
    border-radius:5px;
}

button{
    padding:12px 25px;
    background:#2d89ef;
    color:white;
    border:none;
    border-radius:8px;
    cursor:pointer;
    font-size:16px;
}

button:hover{
    background:#1b5fbf;
}
.info-bar{
    background: linear-gradient(135deg, #2d89ef, #1b5fbf);
    color:white;
    padding:12px;
    border-radius:8px;
    margin-bottom:15px;
    text-align:center;
    font-size:15px;
    box-shadow:0 4px 10px rgba(0,0,0,0.2);
}
</style>
</head>

<body>

<div class="container">
<h2>Enter Marks</h2>


<%
Connection con=null;

try{
Class.forName("com.mysql.cj.jdbc.Driver");
con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123");


// ✅ FETCH SECTION & SUBJECT NAME
PreparedStatement psSec = con.prepareStatement(
"SELECT section_name FROM sections WHERE section_id=?"
);
psSec.setInt(1, Integer.parseInt(sectionId));
ResultSet rsSec = psSec.executeQuery();

if(rsSec.next()){
    sectionName = rsSec.getString("section_name");
}

PreparedStatement psSub = con.prepareStatement(
"SELECT subject_name FROM subjects WHERE subject_id=?"
);
psSub.setInt(1, Integer.parseInt(subjectId));
ResultSet rsSub = psSub.executeQuery();

if(rsSub.next()){
    subjectName = rsSub.getString("subject_name");
}
%>

<div style="
background: linear-gradient(135deg, #2d89ef, #1b5fbf);
color: white;
padding: 18px;
border-radius: 12px;
margin-bottom: 20px;
box-shadow: 0 6px 15px rgba(0,0,0,0.2);
display: flex;
justify-content: space-between;
flex-wrap: wrap;
font-size: 16px;
">

<div>
<b>Class:</b> <%= classId != null ? classId : "-" %>
</div>

<div>
<b>Section:</b> <%= (sectionName != null && !sectionName.isEmpty()) ? sectionName : "-" %>
</div>

<div>
<b>Subject:</b> <%= (subjectName != null && !subjectName.isEmpty()) ? subjectName : "-" %>
</div>

</div>
<form method="post" action="<%=request.getContextPath()%>/SaveMarksServlet">

<!-- Exam -->
<label>Select Exam</label>
<select name="exam_id" required>
<option value="">Select Exam</option>

<%
PreparedStatement psExam = con.prepareStatement(
"SELECT exam_id,exam_name FROM exams");

ResultSet rsExam = psExam.executeQuery();

while(rsExam.next()){
%>

<option value="<%=rsExam.getInt("exam_id")%>">
<%=rsExam.getString("exam_name")%>
</option>

<%
}
%>
</select>
<br><br>
<!-- Total -->
<label>Total Marks</label>
<select name="total_marks">
<option value="25">25</option>
<option value="50">50</option>
<option value="100">100</option>
</select>
<br><br>

<input type="hidden" name="subject_id" value="<%=request.getParameter("subject_id")%>">
<input type="hidden" name="class_id" value="<%=request.getParameter("class_id")%>">
<input type="hidden" name="section_id" value="<%=request.getParameter("section_id")%>">




<table>

<tr>
<th>Roll</th>
<th>Student Name</th>
<th>Marks</th>
</tr>

<%
PreparedStatement psStud = con.prepareStatement(
"SELECT e.enrollment_id, e.roll_number, s.full_name " +
"FROM enrollments e " +
"JOIN students s ON e.student_id = s.student_id " +
"WHERE e.class_id=? AND e.section_id=? AND e.status='active' " +
"ORDER BY e.roll_number"
);

psStud.setInt(1, Integer.parseInt(classId));
psStud.setInt(2, Integer.parseInt(sectionId));

ResultSet rsStud = psStud.executeQuery();

while(rsStud.next()){
    int eid = rsStud.getInt("enrollment_id");
%>

<tr>

<td><%= rsStud.getInt("roll_number") %></td>

<td><%= rsStud.getString("full_name") %></td>

<td>
<input type="number" name="marks_<%=eid%>" required>
<input type="hidden" name="enrollment_id" value="<%=eid%>">
</td>

</tr>

<%
}
%>

</table>

<br>

<button type="submit">Submit Marks</button>

</form>

<%
}catch(Exception e){
out.println(e);
}
%>

</div>

</body>
</html>