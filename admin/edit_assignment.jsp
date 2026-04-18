<%@ page import="java.sql.*" %>

<%
String id = request.getParameter("id");

Connection con = null;

int teacherId=0, classId=0, sectionId=0, subjectId=0;

try{
Class.forName("com.mysql.cj.jdbc.Driver");
con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

// 🔥 Existing data fetch
PreparedStatement ps = con.prepareStatement(
"SELECT * FROM teacher_assignments WHERE assignment_id=?"
);
ps.setInt(1, Integer.parseInt(id));
ResultSet rs = ps.executeQuery();

if(rs.next()){
    teacherId = rs.getInt("teacher_id");
    classId = rs.getInt("class_id");
    sectionId = rs.getInt("section_id");
    subjectId = rs.getInt("subject_id");
}

}catch(Exception e){
out.println(e);
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Assignment</title>
</head>

<body>

<h2>Edit Assignment</h2>

<form method="post" action="<%=request.getContextPath()%>/UpdateAssignmentServlet">

<input type="hidden" name="assignment_id" value="<%=id%>">

<!-- Teacher -->
<select name="teacher_id">
<%
PreparedStatement psT = con.prepareStatement("SELECT * FROM teachers");
ResultSet rsT = psT.executeQuery();

while(rsT.next()){
int tid = rsT.getInt("teacher_id");
%>

<option value="<%=tid%>" <%= (tid==teacherId)?"selected":"" %>>
<%=rsT.getString("full_name")%>
</option>

<% } %>
</select>

<!-- Class -->
<select name="class_id">
<%
PreparedStatement psC = con.prepareStatement("SELECT * FROM classes");
ResultSet rsC = psC.executeQuery();

while(rsC.next()){
int cid = rsC.getInt("class_id");
%>

<option value="<%=cid%>" <%= (cid==classId)?"selected":"" %>>
<%=rsC.getString("class_name")%>
</option>

<% } %>
</select>

<!-- Section -->
<select name="section_id">
<%
PreparedStatement psS = con.prepareStatement("SELECT * FROM sections WHERE class_id=?");
psS.setInt(1, classId);
ResultSet rsS = psS.executeQuery();

while(rsS.next()){
int sid = rsS.getInt("section_id");
%>

<option value="<%=sid%>" <%= (sid==sectionId)?"selected":"" %>>
<%=rsS.getString("section_name")%>
</option>

<% } %>
</select>

<!-- Subject -->
<select name="subject_id">
<%
PreparedStatement psSub = con.prepareStatement("SELECT * FROM subjects");
ResultSet rsSub = psSub.executeQuery();

while(rsSub.next()){
int subid = rsSub.getInt("subject_id");
%>

<option value="<%=subid%>" <%= (subid==subjectId)?"selected":"" %>>
<%=rsSub.getString("subject_name")%>
</option>

<% } %>
</select>

<br><br>
<button type="submit">Update</button>

</form>

</body>
</html>