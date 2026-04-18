<%@ page import="java.sql.*,java.util.*" %>

<%

Integer subjectId = (Integer)session.getAttribute("subject_id");

if(subjectId==null){
response.sendRedirect("teacherLogin.jsp");
return;
}

Connection con=null;
PreparedStatement psCheck=null;
PreparedStatement psInsert=null;
PreparedStatement psUpdate=null;

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

/* Filhal exam id fixed */

int examId=1;

/* Queries */

String checkQuery="SELECT mark_id FROM marks WHERE enrollment_id=? AND subject_id=? AND exam_id=?";
String insertQuery="INSERT INTO marks(enrollment_id,subject_id,exam_id,marks_obtained,total_marks) VALUES(?,?,?,?,100)";
String updateQuery="UPDATE marks SET marks_obtained=? WHERE enrollment_id=? AND subject_id=? AND exam_id=?";

psCheck=con.prepareStatement(checkQuery);
psInsert=con.prepareStatement(insertQuery);
psUpdate=con.prepareStatement(updateQuery);

/* All parameters */

Enumeration<String> params=request.getParameterNames();

while(params.hasMoreElements()){

String paramName=params.nextElement();

if(paramName.startsWith("marks_")){

int enrollmentId=Integer.parseInt(paramName.split("_")[1]);

int marks=Integer.parseInt(request.getParameter(paramName));

/* check if already exists */

psCheck.setInt(1,enrollmentId);
psCheck.setInt(2,subjectId);
psCheck.setInt(3,examId);

ResultSet rs=psCheck.executeQuery();

if(rs.next()){

/* update */

psUpdate.setInt(1,marks);
psUpdate.setInt(2,enrollmentId);
psUpdate.setInt(3,subjectId);
psUpdate.setInt(4,examId);

psUpdate.executeUpdate();

}else{

/* insert */

psInsert.setInt(1,enrollmentId);
psInsert.setInt(2,subjectId);
psInsert.setInt(3,examId);
psInsert.setInt(4,marks);

psInsert.executeUpdate();

}

}

}

response.sendRedirect("teacherDashboard.jsp");

%>
