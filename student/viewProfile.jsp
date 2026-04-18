<%@ page import="java.sql.*" %>

<%

String admission = (String)session.getAttribute("admissionNumber");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/heera_academy",
"root",
"Zakir@123");

ps = con.prepareStatement(
"SELECT st.*, c.class_name, sec.section_name " +
"FROM students st " +
"JOIN enrollments e ON st.student_id = e.student_id " +
"JOIN classes c ON e.class_id = c.class_id " +
"LEFT JOIN sections sec ON e.section_id = sec.section_id " +
"WHERE st.admission_number=?"
);

ps.setString(1, admission);

rs = ps.executeQuery();

if(rs.next()){

%>
<!DOCTYPE html>
<html>
<head>

<title>Student Profile</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
}

.profile{
width:80%;
margin:auto;
background:white;
padding:20px;
border-radius:10px;
box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

.photo{
text-align:center;
margin-bottom:20px;
}

.photo img{
width:120px;
height:150px;
object-fit:cover;
border:2px solid #555;
}

table{
width:100%;
border-collapse:collapse;
}

td{
padding:10px;
border-bottom:1px solid #ddd;
}

.label{
font-weight:bold;
width:200px;
}

.tabs{
display:flex;
border-bottom:2px solid #ddd;
margin-bottom:20px;
}

.tab{
padding:10px 20px;
cursor:pointer;
background:#eee;
margin-right:5px;
border-radius:5px 5px 0 0;
}

.tab.active{
background:#1abc9c;
color:white;
}

.tab-content{
display:none;
background:white;
padding:20px;
border-radius:0 10px 10px 10px;
box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

.tab-content.active{
display:block;
}
</style>

</head>

<body>

<div class="profile">

<div class="photo">

<img src="../images/<%=rs.getString("photo_name")%>">

<h2><%=rs.getString("full_name")%></h2>

</div>

<div class="tabs">

<div class="tab active" onclick="openTab('personal', this)">Personal</div>
<div class="tab" onclick="openTab('parents', this)">Parents</div>
<div class="tab" onclick="openTab('address', this)">Address</div>
<div class="tab" onclick="openTab('school', this)">Previous School</div>
<div class="tab" onclick="openTab('bank', this)">Bank Details</div>

</div>

<!-- Personal Details -->

<div id="personal" class="tab-content active">

<table>

<tr>
<td class="label">Admission Number</td>
<td><%=rs.getString("admission_number")%></td>
</tr>

<tr>
<td class="label">Date of Birth</td>
<td><%=rs.getString("dob")%></td>
</tr>

<tr>
<td class="label">Gender</td>
<td><%=rs.getString("gender")%></td>
</tr>

<tr>
<td class="label">Class</td>
<td><%=rs.getString("class_name")%></td>
</tr>

<tr>
<td class="label">Section</td>
<td>
<%
String section = rs.getString("section_name");

if(section == null){
    out.print("Not Assigned");
}else{
    out.print(section);
}
%>
</td>
</tr>

<tr>
<td class="label">WhatsApp Number</td>
<td><%=rs.getString("whatsapp_number")%></td>
</tr>

</table>

</div>

<!-- Parents Details -->

<div id="parents" class="tab-content">

<table>

<tr>
<td class="label">Father Name</td>
<td><%=rs.getString("father_name")%></td>
</tr>

<tr>
<td class="label">Father Occupation</td>
<td><%=rs.getString("father_occupation")%></td>
</tr>

<tr>
<td class="label">Mother Name</td>
<td><%=rs.getString("mother_name")%></td>
</tr>

<tr>
<td class="label">Mother Contact</td>
<td><%=rs.getString("mother_contact")%></td>
</tr>

</table>

</div>

<!-- Address -->

<div id="address" class="tab-content">

<table>

<tr>
<td class="label">Village</td>
<td><%=rs.getString("village")%></td>
</tr>

<tr>
<td class="label">Post Office</td>
<td><%=rs.getString("post_office")%></td>
</tr>

<tr>
<td class="label">Police Station</td>
<td><%=rs.getString("police_station")%></td>
</tr>

<tr>
<td class="label">District</td>
<td><%=rs.getString("district")%></td>
</tr>

<tr>
<td class="label">State</td>
<td><%=rs.getString("state")%></td>
</tr>

</table>

</div>

<!-- Previous School -->

<div id="school" class="tab-content">

<table>

<tr>
<td class="label">Previous School</td>
<td><%=rs.getString("previous_school_name")%></td>
</tr>

<tr>
<td class="label">Previous Class</td>
<td><%=rs.getString("previous_class")%></td>
</tr>

<tr>
<td class="label">Reason for Leaving</td>
<td><%=rs.getString("reason_for_leaving")%></td>
</tr>

</table>

</div>

<!-- Bank Details -->

<div id="bank" class="tab-content">

<table>

<tr>
<td class="label">Bank Name</td>
<td><%=rs.getString("bank_name")%></td>
</tr>

<tr>
<td class="label">Branch</td>
<td><%=rs.getString("branch_name")%></td>
</tr>

<tr>
<td class="label">Account Number</td>
<td><%=rs.getString("account_number")%></td>
</tr>

<tr>
<td class="label">IFSC</td>
<td><%=rs.getString("ifsc_code")%></td>
</tr>

</table>

</div>

</div>


<script>

function openTab(tabId, element){

    var contents = document.querySelectorAll(".tab-content");
    var tabs = document.querySelectorAll(".tab");

    contents.forEach(c => c.classList.remove("active"));
    tabs.forEach(t => t.classList.remove("active"));

    document.getElementById(tabId).classList.add("active");

    element.classList.add("active");
}

</script>
</body>
</html>
<%

}

else{

out.println("No Record Found");

}

}

catch(Exception e){

e.printStackTrace();

}

%>