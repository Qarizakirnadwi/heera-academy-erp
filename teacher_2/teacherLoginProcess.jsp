<%@ page import="java.sql.*" %>

<%

String username = request.getParameter("username");
String password = request.getParameter("password");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

Class.forName("com.mysql.cj.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

String query = "SELECT * FROM teachers WHERE username=? AND password=?";

ps = con.prepareStatement(query);

ps.setString(1,username);
ps.setString(2,password);

rs = ps.executeQuery();

if(rs.next()){

Integer classId = rs.getInt("class_id");
Integer subjectId = rs.getInt("subject_id");

if(classId == 0 || subjectId == 0){

out.println("<h3>Teacher not assigned to class or subject</h3>");

}else{

session.setAttribute("teacher_id",rs.getInt("teacher_id"));
session.setAttribute("class_id",classId);
session.setAttribute("subject_id",subjectId);
session.setAttribute("teacher_name",rs.getString("first_name"));

RequestDispatcher rd = request.getRequestDispatcher("teacher/teacherDashboard.jsp");
rd.forward(request, response);

}

}else{

out.println("<h3>Invalid Username or Password</h3>");

}

%>
