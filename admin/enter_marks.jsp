<%
Integer teacherId = (Integer) session.getAttribute("teacher_id");

if(teacherId == null){
    response.sendRedirect("../login.jsp");
    return;
}
%>
<%@ page import="java.sql.*" %>

<h2>Enter Student Marks</h2>

<form action="../SaveMarksServlet" method="post">

<table border="1" cellpadding="10">
<tr>
    <th>Roll No</th>
    <th>Student Name</th>
    <th>Marks</th>
</tr>

<%


Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy","root","Zakir@123"
);

PreparedStatement ps = con.prepareStatement(
"SELECT s.full_name, e.enrollment_id, e.roll_number " +
"FROM students s " +
"JOIN enrollments e ON s.student_id = e.student_id " +
"JOIN teacher_assignments ta ON e.class_id = ta.class_id AND e.section_id = ta.section_id " +
"WHERE ta.teacher_id=?"
);

ps.setInt(1, teacherId);
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
<td><%=rs.getString("roll_number")%></td>
<td><%=rs.getString("full_name")%></td>

<td>
<input type="hidden" name="enrollment_id" value="<%=rs.getInt("enrollment_id")%>">
<input type="number" name="marks" required>
</td>

</tr>

<%
}
con.close();
%>

</table>

<br>
Exam ID: <input type="number" name="exam_id" required><br><br>
Subject ID: <input type="number" name="subject_id" required><br><br>

<button type="submit">Save Marks</button>

</form>