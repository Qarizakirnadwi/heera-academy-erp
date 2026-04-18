<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<%
String admissionNumber = (String)session.getAttribute("admissionNumber");
String selectedExam = request.getParameter("exam_name");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

int totalObtained = 0;
int totalMarks = 0;

String studentName = "";
String className = "";
String sectionName = "";
String photo = "";
int studentId = 0;   // ✅ NEW
try{

Class.forName("com.mysql.cj.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

/* Get exam_id */
int examId = 0;

if(selectedExam != null && !selectedExam.equals("Final Report")){
    PreparedStatement psExam = con.prepareStatement(
        "SELECT exam_id FROM exams WHERE exam_name = ?"
    );
    psExam.setString(1, selectedExam);
    ResultSet rsExam = psExam.executeQuery();

    if(rsExam.next()){
        examId = rsExam.getInt("exam_id");
    }
}


/* Student Name */
PreparedStatement psStudent = con.prepareStatement(
"SELECT s.student_id, s.full_name, s.photo_name, c.class_name, sec.section_name " +
"FROM students s " +
"LEFT JOIN enrollments e ON s.student_id = e.student_id " +
"LEFT JOIN classes c ON e.class_id = c.class_id " +
"LEFT JOIN sections sec ON e.section_id = sec.section_id " +
"WHERE s.admission_number=?"
);
psStudent.setString(1, admissionNumber);
ResultSet rsStudent = psStudent.executeQuery();

if(rsStudent.next()){
    studentName = rsStudent.getString("full_name");
    className = rsStudent.getString("class_name");
    sectionName = rsStudent.getString("section_name");
    photo = rsStudent.getString("photo_name");
    studentId = rsStudent.getInt("student_id");
}

/* Result Query */
if(examId != 0){
String sql = "SELECT s.subject_name, m.marks_obtained, m.total_marks " +
"FROM marks m " +
"JOIN subjects s ON m.subject_id = s.subject_id " +
"JOIN enrollments e ON m.enrollment_id = e.enrollment_id " +
"JOIN students st ON e.student_id = st.student_id " +
"WHERE st.admission_number = ? " +
"AND m.exam_id = ?";

ps = con.prepareStatement(sql);
ps.setString(1, admissionNumber);
ps.setInt(2, examId);

rs = ps.executeQuery();
}
%>

<html>
<head>
<title>Download Report Card</title>

<style>

body{
    font-family: 'Segoe UI', Arial;
    background:#f5f5f5;
    margin:0;
    padding:20px;
}

/* A4 SIZE */
.report-card{
    width:794px;
    min-height:1123px;
    margin:auto;
    background:white;
    padding:40px;
    border:1px solid #ccc;
    box-shadow:0 0 10px rgba(0,0,0,0.1);
    position:relative;
}

/* HEADER */
.header{
    display:flex;
    align-items:center;
    justify-content:center;
    border-bottom:2px solid #000;
    padding-bottom:10px;
    margin-bottom:25px;
    position:relative;
}

/* SCHOOL LOGO */
.logo{
    position:absolute;
    left:0;
}

.logo img{
    width:60px;
}

/* SCHOOL NAME */
.school{
    font-size:22px;
    font-weight:bold;
    text-align:center;
}

.title{
    font-size:18px;
    margin-top:5px;
}

/* STUDENT BLOCK */
.student-section{
    position:relative;
    margin-bottom:30px;
    min-height:130px;
}

/* PHOTO */
.photo{
    position:absolute;
    left:0;
    top:0;
}

.photo img{
    width:100px;
    height:120px;
    object-fit:cover;
    border:2px solid #000;
    border-radius:6px;
}

/* STUDENT INFO CENTER */
.info{
    text-align:center;
    font-size:15px;
    line-height:1.8;
}

/* BADGE */
.badge{
    display:inline-block;
    padding:4px 10px;
    border-radius:12px;
    background:#000;
    color:white;
    font-size:12px;
    margin:2px;
}

/* TABLE */
table{
    width:100%;
    border-collapse:collapse;
    margin-top:10px;
}

th, td{
    border:1px solid #333;
    padding:10px;
    text-align:center;
}

th{
    background:#222;
    color:white;
}

tr:nth-child(even){
    background:#f9f9f9;
}

.total{
    font-weight:bold;
    background:#eee;
}

/* RESULT */
.result{
    margin-top:20px;
    font-size:16px;
    font-weight:bold;
}

/* SIGNATURES */
.signatures{
    position:absolute;
    bottom:40px;
    width:90%;
    left:5%;
    display:flex;
    justify-content:space-between;
    text-align:center;
}

.sign-box{
    width:200px;
}

.sign-line{
    margin-top:40px;
    border-top:1px solid #000;
}

/* BUTTONS */
.buttons{
    text-align:center;
    margin-top:20px;
}

button{
    padding:10px 20px;
    margin:5px;
    font-size:14px;
    cursor:pointer;
}

/* PRINT */
@media print{
    body{
        background:white;
        padding:0;
    }
    .report-card{
        box-shadow:none;
        border:none;
    }
    .buttons{
        display:none;
    }
}

</style>
</head>

<body>

<div class="report-card">

<!-- HEADER -->
<div class="header">

    <div class="logo">
        <img src="../images/logo.png">
    </div>

    <div>
        <div class="school">Heera Academy Intermediate School</div>
        <div class="title">Student Report Card</div>
    </div>

</div>

<!-- STUDENT SECTION -->
<div class="student-section">

    <!-- PHOTO -->
    <div class="photo">
        <img src="../images/<%= (photo!=null ? photo : "default.png") %>">
    </div>

    <!-- INFO -->
    <div class="info">
        <b>Name:</b> <%=studentName%> <br>
        <b>Admission No:</b> <%=admissionNumber%> <br>

        <b>Class:</b> 
        <span class="badge"><%=className%></span>

        <b>Section:</b> 
        <span class="badge">
        <%= (sectionName==null ? "NA" : sectionName) %>
        </span>

        <br>
        <b>Exam:</b> <%=selectedExam%>
    </div>

</div>

<!-- TABLE -->
<table>

<tr>
<th>Subject</th>
<th>Marks Obtained</th>
<th>Total Marks</th>
</tr>

<%
boolean hasResult = false;

if(rs != null){
while(rs.next()){

hasResult = true;

int obtained = rs.getInt("marks_obtained");
int total = rs.getInt("total_marks");

totalObtained += obtained;
totalMarks += total;
%>

<tr>
<td><%=rs.getString("subject_name")%></td>
<td><%=obtained%></td>
<td><%=total%></td>
</tr>

<%
}
}

if(!hasResult){
%>

<tr>
<td colspan="3">Result Not Published Yet</td>
</tr>

<%
}
%>

<tr class="total">
<td>Total</td>
<td><%=totalObtained%></td>
<td><%=totalMarks%></td>
</tr>

</table>

</table>

<%
double percentage = 0;

if(totalMarks > 0){
    percentage = (double) totalObtained / totalMarks * 100;
}

String grade = "";

if(percentage >= 90) grade = "A+";
else if(percentage >= 80) grade = "A";
else if(percentage >= 70) grade = "B";
else if(percentage >= 60) grade = "C";
else if(percentage >= 50) grade = "D";
else grade = "Fail";
%>
<!-- RESULT -->
<div class="result">
Percentage: <%=String.format("%.2f", percentage)%> % 

</div>
<div class="result">
Grade: <%=grade%>
</div>
<!-- SIGNATURES -->
<div class="signatures">

    <div class="sign-box">
        <div class="sign-line"></div>
        Class Teacher Signature
    </div>

    <div class="sign-box">
        <div class="sign-line"></div>
        Principal Signature
    </div>

</div>

<!-- BUTTONS -->
<div class="buttons">
<button onclick="window.print()">Print</button>
<button onclick="window.close()">Close</button>
<a href="../ReportCardPDFServlet?id=<%=studentId%>&exam_name=<%=selectedExam%>">
    <button>Download PDF</button>
</a>
</div>

</div>

</body>
</html>

<%
}catch(Exception e){
out.println(e);
}
%>