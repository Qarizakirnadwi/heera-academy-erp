<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
String admissionNumber = (String)session.getAttribute("admissionNumber");
String photo = (String)session.getAttribute("studentPhoto");
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

int totalObtained = 0;
int totalMarks = 0;

String studentName = "";

String selectedExam = request.getParameter("exam_name");
if(selectedExam == null) selectedExam = "No Exam Selected";

/* Final Report variables */
double finalPercentage = 0;
double fu = 0, su = 0, hy = 0, an = 0;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

/* FINAL REPORT LOGIC */
if("Final Report".equals(selectedExam)){

    String[] exams = {"First Unit", "Second Unit", "Half Yearly", "Annual"};
    double[] weights = {0.10, 0.10, 0.30, 0.50};

    double totalFinal = 0;
    boolean incomplete = false;

    for(int i=0; i<exams.length; i++){

        PreparedStatement psExam = con.prepareStatement(
            "SELECT exam_id FROM exams WHERE exam_name=?"
        );
        psExam.setString(1, exams[i]);
        ResultSet rsExam = psExam.executeQuery();

        int exId = 0;
        if(rsExam.next()){
            exId = rsExam.getInt("exam_id");
        }

        PreparedStatement psMarks = con.prepareStatement(
            "SELECT SUM(m.marks_obtained) AS obt, SUM(m.total_marks) AS tot " +
            "FROM marks m " +
            "JOIN enrollments e ON m.enrollment_id = e.enrollment_id " +
            "JOIN students st ON e.student_id = st.student_id " +
            "WHERE st.admission_number=? AND m.exam_id=?"
        );

        psMarks.setString(1, admissionNumber);
        psMarks.setInt(2, exId);

        ResultSet rsMarks = psMarks.executeQuery();

        if(rsMarks.next() && rsMarks.getInt("tot") > 0){

            double percent = (double)rsMarks.getInt("obt") / rsMarks.getInt("tot") * 100;

            if(exams[i].equals("First Unit")) fu = percent;
            if(exams[i].equals("Second Unit")) su = percent;
            if(exams[i].equals("Half Yearly")) hy = percent;
            if(exams[i].equals("Annual")) an = percent;

            totalFinal += percent * weights[i];

        }else{
            incomplete = true;
        }
    }

    if(!incomplete){
        finalPercentage = totalFinal;
    }
}

/* GET EXAM ID */
int examId = 0;

if(!"Final Report".equals(selectedExam) && !"No Exam Selected".equals(selectedExam)){

    PreparedStatement psExamId = con.prepareStatement(
        "SELECT exam_id FROM exams WHERE exam_name = ?"
    );

    psExamId.setString(1, selectedExam);
    ResultSet rsExamId = psExamId.executeQuery();

    if(rsExamId.next()){
        examId = rsExamId.getInt("exam_id");
    }
}

/* Student Name */
PreparedStatement psStudent = con.prepareStatement(
"SELECT s.full_name, c.class_name, sec.section_name " +
"FROM students s " +
"LEFT JOIN enrollments e ON s.student_id = e.student_id " +
"LEFT JOIN classes c ON e.class_id = c.class_id " +
"LEFT JOIN sections sec ON e.section_id = sec.section_id " +
"WHERE s.admission_number=?"
);

String className = "";
String sectionName = "";

psStudent.setString(1, admissionNumber);
ResultSet rsStudent = psStudent.executeQuery();

if(rsStudent.next()){
    studentName = rsStudent.getString("full_name");
    className = rsStudent.getString("class_name");
    sectionName = rsStudent.getString("section_name");
}

/* NORMAL RESULT QUERY */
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
<meta charset="UTF-8">
<title>My Results</title>

<style>
body{
margin:0;
font-family:'Segoe UI', Tahoma, sans-serif;
background:linear-gradient(to right, #eef2f3, #dfe9f3);

}

/* Layout */
.main-container{
display:flex;
}

/* Sidebar */
.sidebar{
width:260px;
min-height:100vh;
background:linear-gradient(180deg,#2c3e50,#1a252f);
color:white;
padding:25px;
box-shadow:4px 0 15px rgba(0,0,0,0.2);
}

.sidebar h3{
text-align:center;
margin-bottom:25px;
}

.sidebar select, .sidebar button{
width:100%;
padding:12px;
margin-bottom:15px;
border:none;
border-radius:8px;
font-size:14px;
}

.sidebar select{
background:white;
color:#333;
}

.sidebar button{
background:#1abc9c;
color:white;
font-weight:bold;
transition:0.3s;
}

.sidebar button:hover{
background:#16a085;
transform:scale(1.03);
}

/* Content */
.content{
flex:1;
padding:5px;

}

/* Card */
.container{
background:rgb(240, 122, 249);
padding:5px;
border-radius:20px;
box-shadow:0 10px 30px rgba(0,0,0,0.1);
animation:fadeIn 0.5s ease-in-out;
}

/* Header */
h2{
margin:0 20px 20px 20px;
padding:15px;
background:linear-gradient(45deg,#2c3e50,#34495e);
color:white;
border-radius:12px;
text-align:center;
box-shadow:0 4px 10px rgba(0,0,0,0.2);
letter-spacing:1px;
font-size: 42px;
}

.school-name{
text-align:center;
font-size:20px;
font-weight:bold;
color:#34495e;

}

.student-info{
text-align:center;
font-size:18px;
}

.exam-title{
text-align:center;
font-size:18px;
font-weight:bold;
color:#f60303;
margin-bottom:10px;
}

/* Table */
table{
width:100%;
border-collapse:collapse;
border-radius:10px;
overflow:hidden;
font-weight: 600;
}

th{
background:#2c3e50;
color:white;
padding:14px;
}

td{
padding:5px;
text-align:center;
border-bottom:1px solid #eee;
}

/* tr:nth-child(even){
background:#f9fbfc;
} */

tr:hover{
background:#eef7ff;
transition:0.3s;
}

.total{
font-weight:bold;
background:#dfeaf5;
font-size:18px;
}

/* Result Box */
.result-box{
text-align:center;
margin-top:20px;
padding:5px;
background:#f4f8fb;
border-radius:10px;
}
.result-box p{
    font-size: 20px;
    font-weight: bold;
    
}
.grade{
font-size:30px;
font-weight:bold;
color:#27ae60;
}

p{
    margin: 5px 0;
}
/* Animation */
@keyframes fadeIn{
from{opacity:0; transform:translateY(10px);}
to{opacity:1; transform:translateY(0);}
}
.badge{
display:inline-block;
padding:6px 12px;
border-radius:20px;
background:#1abc9c;
color:white;
font-weight:bold;
margin:3px;
font-size:14px;
}
</style>

</head>

<body>

<div class="main-container">

<div class="sidebar">
<h3>📊 Results Panel</h3>

<form method="get">
<select name="exam_name" required>
<option value="">-- Select Exam --</option>

<%
PreparedStatement psExam = con.prepareStatement("SELECT exam_name FROM exams");
ResultSet rsExam = psExam.executeQuery();
while(rsExam.next()){
%>
<option value="<%=rsExam.getString("exam_name")%>">
<%=rsExam.getString("exam_name")%>
</option>
<% } %>

<option value="Final Report">Final Report</option>

</select>

<button type="submit">View Result</button>
<button type="button" onclick="downloadReport()">Download Report</button>
</form>
</div>

<div class="content">
<div class="container">

<h2>Student Report Card</h2>

<div class="school-name">Heera Academy Intermediate School</div>

<div style="position:relative; margin-left:50px; margin-bottom: 50px;">

    <!-- PHOTO (LEFT FIXED) -->
    <img src="../images/<%= (photo!=null ? photo : "default.png") %>" 
    style="position:absolute; left:0; top:0; width:110px; height:130px; object-fit:cover; border-radius:8px; border:2px solid #555;">

    <!-- CENTER CONTENT -->
    <div style="text-align:center;">
        <b>Name:</b> <%=studentName%><br>
        <b>Admission:</b> <%=admissionNumber%><br>

        <b>Class:</b> 
        <span class="badge"><%=className%></span>

        <b>Section:</b> 
        <span class="badge">
        <%
        if(sectionName == null){
            out.print("NA");
        }else{
            out.print(sectionName);
        }
        %>
        </span>
    </div>

</div>

<div class="exam-title">Exam: <%=selectedExam%></div>

<% if(!"Final Report".equals(selectedExam)){ %>

<table>
<tr><th>Subject</th><th>Marks</th><th>Total</th></tr>

<%
if(rs != null){
while(rs.next()){
int ob = rs.getInt("marks_obtained");
int tm = rs.getInt("total_marks");
totalObtained += ob;
totalMarks += tm;
%>
<tr>
<td><%=rs.getString("subject_name")%></td>
<td><%=ob%></td>
<td><%=tm%></td>
</tr>
<% }} %>

<tr class="total">
<td>Total</td>
<td><%=totalObtained%></td>
<td><%=totalMarks%></td>
</tr>
</table>

<%
double percentage = (totalMarks>0)? (double)totalObtained/totalMarks*100:0;
String grade="";
if(percentage>=90) grade="A+";
else if(percentage>=80) grade="A";
else if(percentage>=70) grade="B";
else if(percentage>=60) grade="C";
else if(percentage>=50) grade="D";
else grade="Fail";
%>

<div class="result-box">
<p>Percentage: <%=String.format("%.2f",percentage)%>%</p>
<p class="grade"> Grade : <%=grade%></p>
</div>

<% } else { %>

<h3>Final Report Breakdown</h3>

<table>
<tr><th>Exam</th><th>%</th><th>Weight</th></tr>
<tr><td>First Unit</td><td><%=String.format("%.2f",fu)%>%</td><td>10%</td></tr>
<tr><td>Second Unit</td><td><%=String.format("%.2f",su)%>%</td><td>10%</td></tr>
<tr><td>Half Yearly</td><td><%=String.format("%.2f",hy)%>%</td><td>30%</td></tr>
<tr><td>Annual</td><td><%=String.format("%.2f",an)%>%</td><td>50%</td></tr>
</table>

<%
String finalGrade="";
if(finalPercentage>=90) finalGrade="A+";
else if(finalPercentage>=80) finalGrade="A";
else if(finalPercentage>=70) finalGrade="B";
else if(finalPercentage>=60) finalGrade="C";
else if(finalPercentage>=50) finalGrade="D";
else finalGrade="Fail";
%>

<div class="result-box">
<p>Final Percentage: <%=String.format("%.2f",finalPercentage)%>%</p>
<p class="grade"> Grade : <%=finalGrade%></p>
</div>

<% } %>

</div>
</div>
</div>

<script>
function downloadReport(){
var exam=document.querySelector("select").value;
if(exam===""){alert("Select exam");return;}
window.open("download_report.jsp?exam_name="+encodeURIComponent(exam));
}
</script>

</body>
</html>

<%
}catch(Exception e){
out.println(e);
}
%>