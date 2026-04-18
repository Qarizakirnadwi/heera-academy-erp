<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("adminLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Assign Teacher</title>



<style>
body{
    font-family: Arial;
    background:#f4f6f9;
    padding:20px;
}

.container{
    width:800px;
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

select, button{
    width:100%;
    padding:10px;
    margin:10px 0;
    border-radius:5px;
}

select{
    width:100%;
    padding:10px;
    margin:10px 0;
    border-radius:5px;
    min-height:40px;   /* 🔥 IMPORTANT */
}
button{
    background:#2d89ef;
    color:white;
    border:none;
    cursor:pointer;
}

button:hover{
    background:#1b5fbf;
}

table{
    width:100%;
    margin-top:20px;
    border-collapse:collapse;
}

th, td{
    padding:10px;
    border:1px solid #ccc;
    text-align:center;
}

th{
    background:#2d89ef;
    color:white;
}

tr:nth-child(even){
    background:#f2f2f2;
}

tr:hover{
    background:#ddd;
}
</style>
</head>

<body>

<div class="container">

<h2>Assign Teacher</h2>

<%
Connection con=null;
Class.forName("com.mysql.cj.jdbc.Driver");
con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123");
%>

<%
String success = request.getParameter("success");
String error = request.getParameter("error");
%>

<% if(success != null){ %>
    <p style="color:green;"><%=success%></p>
<% } %>

<% if(error != null){ %>
    <p style="color:red;"><%=error%></p>
<% } %>

<form method="post" action="<%=request.getContextPath()%>/AssignTeacherServlet">

<!-- TEACHER -->
<label>Select Teacher</label>
<select name="teacher_id" required>
<option value="">Select Teacher</option>

<%
PreparedStatement psTeacher = con.prepareStatement("SELECT * FROM teachers");
ResultSet rsTeacher = psTeacher.executeQuery();

while(rsTeacher.next()){
%>
<option value="<%=rsTeacher.getInt("teacher_id")%>">
<%=rsTeacher.getString("full_name")%>
</option>
<% } %>

</select>

<!-- CLASS -->
<label>Select Class</label>
<select name="class_id" id="class_id" onchange="loadSections()" required>

<option value="">Select Class</option>

<%
PreparedStatement psClass = con.prepareStatement("SELECT * FROM classes");
ResultSet rsClass = psClass.executeQuery();

while(rsClass.next()){
%>
<option value="<%=rsClass.getInt("class_id")%>">
<%=rsClass.getString("class_name")%>
</option>
<% } %>

</select>

<!-- SECTION -->
<label>Select Section</label>
<select name="section_id" id="section_id" required>
<option>Select Section</option>
</select>

<!-- SUBJECT -->
<label>Select Subject</label>
<select name="subject_id" required>

<option value="">Select Subject</option>

<%
PreparedStatement psSub = con.prepareStatement("SELECT * FROM subjects");
ResultSet rsSub = psSub.executeQuery();

while(rsSub.next()){
%>
<option value="<%=rsSub.getInt("subject_id")%>">
<%=rsSub.getString("subject_name")%>
</option>
<% } %>

</select>

<button type="submit">Assign</button>

</form>

<hr>

<h3 style="text-align:center;">Assigned Teachers List</h3>

<table>

<tr>
<th>Teacher</th>
<th>Class</th>
<th>Section</th>
<th>Subject</th>
<th>Action</th>
</tr>

<%
PreparedStatement psList = con.prepareStatement(
"SELECT ta.assignment_id, t.full_name, c.class_name, sec.section_name, " +
"s.subject_name " +
"FROM teacher_assignments ta " +
"JOIN teachers t ON ta.teacher_id = t.teacher_id " +
"JOIN classes c ON ta.class_id = c.class_id " +
"JOIN sections sec ON ta.section_id = sec.section_id " +
"JOIN subjects s ON ta.subject_id = s.subject_id " +
"ORDER BY t.full_name ASC"
);

ResultSet rsList = psList.executeQuery();

while(rsList.next()){
%>

<tr>
<td><%=rsList.getString("full_name")%></td>
<td><%=rsList.getString("class_name")%></td>
<td><%=rsList.getString("section_name")%></td>
<td><%=rsList.getString("subject_name")%></td>
<td>
    <a href="edit_assignment.jsp?id=<%=rsList.getInt("assignment_id")%>"
       style="color:green; font-weight:bold; margin-right:10px;">
       Edit
    </a>

    <a href="<%=request.getContextPath()%>/DeleteAssignmentServlet?id=<%=rsList.getInt("assignment_id")%>"
       onclick="return confirm('Are you sure to delete?')"
       style="color:red; font-weight:bold;">
       Delete
    </a>
</td>
</tr>

<%
}
%>

</table>

</div>

<script>
function loadSections() {
    let classId = document.getElementById("class_id").value;
    let sectionDropdown = document.getElementById("section_id");

    // Reset first
    sectionDropdown.innerHTML = "<option>Loading...</option>";

    if(classId === ""){
        sectionDropdown.innerHTML = "<option>Select Section</option>";
        return;
    }

    let xhr = new XMLHttpRequest();
    xhr.open("GET", "<%=request.getContextPath()%>/GetSectionsServlet?class_id=" + classId, true);

    xhr.onload = function(){
        if(this.status === 200 && this.responseText.trim() !== ""){
            sectionDropdown.innerHTML = this.responseText;
        } else {
            sectionDropdown.innerHTML = "<option>No Sections Found</option>";
        }
    };

    xhr.onerror = function(){
        sectionDropdown.innerHTML = "<option>Error Loading</option>";
    };

    xhr.send();
}


if(window.location.search.includes("success")){
    document.querySelector("form").reset();
}

</script>
</body>
</html>