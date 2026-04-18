<%@ page import="java.sql.*" %>
<%@ page import="com.itextpdf.text.*" %>
<%@ page import="com.itextpdf.text.pdf.*" %>
<%@ page import="java.text.NumberFormat" %>

<%

/* URL se teacher id lena */
String teacher_id = request.getParameter("id");

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

String name="";
String gender="";
String qualification="";
String hire_date="";
String salary="";
String username="";
String dob="";
String photo="";

try{

Class.forName("com.mysql.cj.jdbc.Driver");

conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

/* YAHAN FIX KIYA GAYA HAI */
ps = conn.prepareStatement("SELECT * FROM teachers WHERE teacher_id=?");
ps.setString(1, teacher_id);

rs = ps.executeQuery();

if(rs.next()){

name = rs.getString("full_name");
gender = rs.getString("gender");
qualification = rs.getString("qualification");
hire_date = rs.getString("hire_date");
salary = rs.getString("salary");
username = rs.getString("username");
dob = rs.getString("dob");
photo = rs.getString("photo");

}

}catch(Exception e){
out.println(e);
}

/* salary null check */

if(salary == null || salary.equals("")){
salary = "0";
}

String formattedSalary="0";

try{
double sal = Double.parseDouble(salary);
NumberFormat nf = NumberFormat.getInstance();
formattedSalary = nf.format(sal);
}catch(Exception e){
formattedSalary="0";
}

%>


<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Appointment Letter</title>

<style>

body{
font-family:Times New Roman;
background:#f2f2f2;
}

.letter{

width:800px;
background:white;
margin:auto;
padding:50px;
border:1px solid #ccc;

}

.letterhead{

display:flex;
align-items:center;
margin-bottom:20px;

}

.logo img{

width:90px;
height:90px;
margin-right:20px;

}

.academy-info h1{

margin:0;
font-size:32px;
color:#2c3e50;

}

.academy-info p{

margin:5px 0;
font-size:14px;

}

hr{

border:1px solid #000;
margin-bottom:30px;

}

.header{

display:flex;
justify-content:space-between;
align-items:center;
margin-bottom:40px;

}

.academy{

text-align:center;
width:100%;

}

.academy h1{
margin:0;
color:#2c3e50;
}

.academy h3{
margin:5px;
font-weight:normal;
}

.photo img{

width:120px;
height:140px;
border:2px solid #333;
padding:3px;
background:white;

}

.content{

font-size:18px;
line-height:30px;

}

.details{

margin-top:30px;

}

.printBtn{

margin-top:40px;
text-align:center;

}

button{

padding:12px 25px;
font-size:16px;
background:#27ae60;
color:white;
border:none;
border-radius:6px;
cursor:pointer;

}

.signature img{

width:180px;
height:auto;
margin-top:10px;

}

@media print{

button{
display:none;
}

body{
background:white;
}

}

</style>

</head>

<body>

<div class="letter">

<div class="letterhead">

<div class="logo">
<img src="<%=request.getContextPath()%>/images/logo.png">
</div>

<div class="academy-info">

<h1>Heera Academy</h1>

<p>
Vill: Kasokhaity, P.O. Magurmari, Dist: Nagaon, Assam<br>
Phone: +91 6002067125 | Email: heeracademy@gmail.com
</p>

</div>

</div>

<hr>

<div class="header">

<div class="academy">

<h1>Heera Academy</h1>
<h3>Official Appointment Letter</h3>

</div>

<div class="photo">
<img src="<%=request.getContextPath()%>/<%=photo%>">
</div>

</div>


<div class="content">

Date : <%=hire_date%>

<br><br>

To,<br>

<b><%=name%></b>

<br><br>

Subject : Appointment as Teacher

<br><br>

Dear <b><%=name%></b>,

<br><br>

We are pleased to appoint you as a <b>Teacher</b> at <b>Heera Academy</b>.  
Your qualifications and experience will be valuable for the academic growth of our students.

<br><br>

<div class="details">

<b>Employee ID :</b> <%=username%> <br>

<b>Password :</b> <%=dob%> <br>

<b>Qualification :</b> <%=qualification%> <br>

<b>Joining Date :</b> <%=hire_date%> <br>

<b>Salary Package :</b> ₹ <%=formattedSalary%> / Month

</div>

<br><br>

You are expected to maintain high professional standards and contribute to the excellence of the institution.

<br><br>

We wish you a successful and rewarding career with us.

<br><br>

Sincerely,

<br><br>

<div class="signature">

<img src="<%=request.getContextPath()%>/images/signature.png">

</div>

<b>HR Department</b><br>
Heera Academy

</div>


<div class="printBtn">

<button onclick="window.print()">Print Appointment Letter</button>

<br><br>

<a href="download_appointment_pdf.jsp?id=<%=teacher_id%>">
<button>Download Appointment Letter (PDF)</button>
</a>

</div>

</div>

</body>

</html>