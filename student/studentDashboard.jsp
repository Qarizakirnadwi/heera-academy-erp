<%
if(session.getAttribute("student") == null){
response.sendRedirect("studentLogin.jsp");
return;
}

String name = (String) session.getAttribute("studentName");
String photo = (String) session.getAttribute("studentPhoto");
String admission = (String) session.getAttribute("admissionNumber");
String studentClass = (String) session.getAttribute("studentClass");
String section = (String) session.getAttribute("studentSection");
%>

<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<title>Student Dashboard</title>

<style>

body{
margin:0;
font-family:Arial;
background:#f4f6f9;
}

/* HEADER */

.header{
background:#2c3e50;
color:white;
padding:15px;
font-size:22px;
text-align:center;
}

/* SIDEBAR */

.sidebar{
width:200px;
height:100vh;
background:#34495e;
position:fixed;
}

.sidebar a{
display:block;
color:white;
padding:15px;
text-decoration:none;
}

.sidebar a:hover{
background:#1abc9c;
}

/* MAIN AREA */

.main{
margin-left:200px;
padding:20px;

}

/* PROFILE CARD */

.profile-card{
background:white;
padding:20px;
border-radius:10px;
box-shadow:0 4px 10px rgba(0,0,0,0.1);
text-align:center;
max-width:300px;
}

.profile-card img{
width:120px;
height:150px;
object-fit:cover;
border:2px solid #555;
border-radius:6px;
}

/* DASHBOARD CARDS */

.cards{
display:flex;
flex-wrap:wrap;
gap:20px;
margin-top:20px;
}

.card-box{
background:white;
width:200px;
padding:20px;
border-radius:10px;
box-shadow:0 4px 8px rgba(0,0,0,0.1);
text-align:center;
font-size:18px;
cursor:pointer;
transition:0.3s;
}

.card-box i{
font-size:30px;
margin-bottom:10px;
}

.card-box:hover{
transform:scale(1.05);
background:#1abc9c;
color:white;
}

/* MOBILE RESPONSIVE */

@media(max-width:768px){

.sidebar{
position:relative;
width:100%;
height:auto;
}

.main{
margin-left:0;
}

.cards{
justify-content:center;
}

}

</style>

</head>

<body>

<div class="header">
Heera Academy - Student Portal
</div>

<div class="sidebar">

<a href="#">Dashboard</a>

<a href="viewProfile.jsp">View Profile</a>

<a href="myResult.jsp">Results</a>

<a href="#">Attendance</a>

<a href="#">Fees</a>

<a href="../LogoutServlet">Logout</a>

</div>

<div class="main">

<h2>Welcome Student</h2>

<div class="card">

 <%
if(photo == null || photo.equals("")){
    photo = "default.png";
}
%>   
<img src="../images/<%=photo%>" 
style="width:120px;
height:150px;
object-fit:cover;
border:2px solid #555;
border-radius:6px;">
<h2><%=name%></h2>
<p>Admission No: <%=admission%></p>
<p>Class: <%=studentClass%></p>

<p>
Section: 
<%
if(section == null){
    out.print("Not Assigned");
}else{
    out.print(section);
}
%>
</p>
</div>

<div class="cards">

<a href="viewProfile.jsp" style="text-decoration:none;">
<div class="card-box">
<i class="fa-solid fa-user"></i>
<br>
My Profile
</div>
</a>

<a href="myResult.jsp" style="text-decoration:none;">
<div class="card-box">
<i class="fa-solid fa-chart-column"></i>
<br>
My Results
</div>
</a>

<a href="#" style="text-decoration:none;">
<div class="card-box">
<i class="fa-solid fa-calendar-check"></i>
<br>
Attendance
</div>
</a>

<a href="#" style="text-decoration:none;">
<div class="card-box">
<i class="fa-solid fa-money-bill"></i>
<br>
Fees Status
</div>
</a>

</div>
</div>

</body>
</html>