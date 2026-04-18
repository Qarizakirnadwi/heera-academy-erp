<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>

<title>Teacher Registered</title>

<style>

body{
font-family:Poppins;
background:#f0f4f8;
text-align:center;
padding-top:100px;
}

.card{
width:500px;
margin:auto;
background:white;
padding:40px;
border-radius:10px;
box-shadow:0 10px 30px rgba(0,0,0,0.2);
}

h2{
color:green;
}

button{
padding:12px 30px;
background:#2d89ef;
color:white;
border:none;
border-radius:25px;
font-size:16px;
cursor:pointer;
margin-top:20px;
}

</style>

</head>

<body>

<div class="card">

<h2>✅ Teacher Registered Successfully</h2>

<p>Employee ID : <b><%=request.getParameter("id")%></b></p>

<a href="appointment_letter.jsp?id=<%=request.getParameter("id")%>">
<a href="appointment_letter.jsp">
<button>Download Appointment Letter</button>
</a>

</a>

</div>

</body>
</html>