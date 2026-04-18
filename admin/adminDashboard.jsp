<%@ page import="java.sql.*" %>

<%
if(session.getAttribute("admin") == null){
response.sendRedirect("adminLogin.jsp");
return;
}

int totalStudents = 0;
int totalTeachers = 0;
int totalClasses = 0;
int newAdmissions = 0;

ResultSet rsClassSection = null;

Connection con = null;
Statement st = null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123"
);

st = con.createStatement();

ResultSet rs1 = st.executeQuery("SELECT COUNT(*) FROM students");
if(rs1.next()){
totalStudents = rs1.getInt(1);
}
rs1.close();

ResultSet rs2 = st.executeQuery("SELECT COUNT(*) FROM teachers");
if(rs2.next()){
totalTeachers = rs2.getInt(1);
}
rs2.close();

ResultSet rs3 = st.executeQuery("SELECT COUNT(*) FROM classes");
if(rs3.next()){
totalClasses = rs3.getInt(1);
}
rs3.close();

ResultSet rs4 = st.executeQuery(
"SELECT COUNT(*) FROM students WHERE admission_date >= CURDATE() - INTERVAL 30 DAY"
);

if(rs4.next()){
newAdmissions = rs4.getInt(1);
}
rs4.close();


rsClassSection = st.executeQuery(

"SELECT c.class_name, sec.section_name, COUNT(s.student_id) AS total " +
"FROM sections sec " +
"JOIN classes c ON sec.class_id = c.class_id " +
"LEFT JOIN students s ON sec.section_id = s.section_id " +
"GROUP BY c.class_name, sec.section_name " +
"ORDER BY c.class_name"

);

}catch(Exception e){
out.println(e);
}
%>
<!DOCTYPE html>
<html lang="en">
  <head>

    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>Admin Dashboard</title>

    <style>
      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial;
      }

      body {
        display: flex;
        min-height: 100vh;
        background: #f4f6f9;
      }

      /* SIDEBAR */

      .sidebar {
        width: 220px;
        background: #2c3e50;
        color: white;
        padding: 20px;
      }

      .sidebar h2 {
        text-align: center;
        margin-bottom: 30px;
      }

      .sidebar a {
        display: block;
        color: white;
        text-decoration: none;
        padding: 12px;
        margin: 10px 0;
        border-radius: 5px;
        transition: 0.3s;
      }

      .sidebar a:hover {
        background: #34495e;
      }

      /* MAIN AREA */

      .main {
        flex: 1;
        padding: 30px;
      }

      .header {
        margin-bottom: 30px;
      }

      .cards {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
      }

      .card {
  padding: 30px;
  border-radius: 12px;
  color: white;
  font-size: 18px;
  text-align: center;
  font-weight: bold;
  transition: all 0.3s ease;
  cursor: pointer;
}

.card h3{
  margin-bottom:10px;
  font-size:20px;
}

.card p{
  font-size:28px;
}

.card:hover{
  transform: translateY(-8px) scale(1.03);
  box-shadow:0 10px 20px rgba(0,0,0,0.2);
}

      .card h3 {
        margin-bottom: 10px;
      }

      .cards .card:nth-child(1){
  background: linear-gradient(45deg,#3498db,#2980b9);
}

.cards .card:nth-child(2){
  background: linear-gradient(45deg,#2ecc71,#27ae60);
}

.cards .card:nth-child(3){
  background: linear-gradient(45deg,#e67e22,#d35400);
}

.cards .card:nth-child(4){
  background: linear-gradient(45deg,#9b59b6,#8e44ad);
}

.section-table{
width:80%;
margin:30px auto;
border-collapse:collapse;
font-family:Arial;
box-shadow:0 5px 15px rgba(0,0,0,0.2);
}

.section-table th{
background:#2c3e50;
color:white;
padding:12px;
font-size:16px;
}

.section-table td{
padding:12px;
text-align:center;
border-bottom:1px solid #ddd;
}

.section-table tr:nth-child(even){
background:#f2f2f2;
}

.section-table tr:hover{
background:#d6eaf8;
transition:0.3s;
}
      /* MOBILE RESPONSIVE */

      @media (max-width: 768px) {
        body {
          flex-direction: column;
        }

        /* Sidebar top par aa jayega */

        .sidebar {
          width: 100%;
          display: flex;
          flex-wrap: wrap;
          justify-content: center;
          gap: 10px;
        }

        .sidebar h2 {
          width: 100%;
          text-align: center;
          margin-bottom: 10px;
        }

        .sidebar a {
          margin: 5px;
          padding: 10px 15px;
        }

        /* Main content */

        .main {
          padding: 20px;
        }

        .cards {
          grid-template-columns: 1fr;
        }
      }

      <style id="md9f6a">

.section-table{
width:80%;
margin:30px auto;
border-collapse:collapse;
font-family:Arial;
box-shadow:0 5px 15px rgba(0,0,0,0.2);
}

.section-table th{
background:#2c3e50;
color:white;
padding:12px;
font-size:16px;
}

.section-table td{
padding:12px;
text-align:center;
border-bottom:1px solid #ddd;
}

.section-table tr:nth-child(even){
background:#f2f2f2;
}

.section-table tr:hover{
background:#d6eaf8;
transition:0.3s;
}

    </style>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  </head>

  <body>
    <!-- SIDEBAR -->

    <div class="sidebar">
      <h2>Admin Panel</h2>

      <a href="#">Dashboard</a>
      <a href="teacher_registration.jsp">Register Teacher</a>
      <a href="assign_teacher.jsp">Assign Teacher</a>
      <a href="assignSection.jsp">Assign Section</a>
      <a href="../form.html">Add Student</a>
      <a href="../students.jsp">View Students</a>
      <a href="searchStudent.jsp">Search Student</a>
      <a href="enterMarks.jsp">Enter Marks</a>
      <a href="../LogoutServlet">Logout</a>
    </div>

    <!-- MAIN CONTENT -->

    <div class="main">
      <div class="header">
        <h1>Welcome Admin</h1>
      </div>

      <div class="cards">
        
       <a href="view_Students.jsp" style="text-decoration:none;">

<div class="card">
  <h3>Total Students</h3>
  <p><%= totalStudents %></p>
</div>

</a>
        <a href="viewClasses.jsp" style="text-decoration:none;">
        <div class="card">
        <h3>Classes</h3>
        <p><%= totalClasses %></p>
        </div>
        </a>

        <div class="card">
          <h3>Teachers</h3>
        <p><%= totalTeachers %></p>
        </div>

        <div class="card">
          <h3>New Admissions</h3>
        <p><%= newAdmissions %></p>
        </div>
      </div>

   
    </div>
  </body>
</html>
