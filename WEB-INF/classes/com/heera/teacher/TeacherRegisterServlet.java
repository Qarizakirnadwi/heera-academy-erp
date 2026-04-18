package com.heera.teacher;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

@WebServlet("/TeacherRegisterServlet")
@MultipartConfig
public class TeacherRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html"); // 🔥 important

        String name = request.getParameter("full_name");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String hireDate = request.getParameter("hire_date");
        String qualification = request.getParameter("qualification");
        String dob = request.getParameter("dob"); // DD-MM-YYYY
        String salary = request.getParameter("salary");
        String bank = request.getParameter("bank_account");
        String ifsc = request.getParameter("ifsc_code");
        String address = request.getParameter("address");

        String subject = request.getParameter("subject_specialization");
        String experience = request.getParameter("experience");
        String emergency = request.getParameter("emergency_contact");

        /* 🔥 SAFE DOB CONVERSION */

        java.sql.Date sqlDOB = null;

        try {
            DateTimeFormatter inputFormat = DateTimeFormatter.ofPattern("dd-MM-yyyy");
            LocalDate parsedDate = LocalDate.parse(dob, inputFormat);
            sqlDOB = java.sql.Date.valueOf(parsedDate);
        } catch (Exception e) {
            response.getWriter().println("<h3>Invalid DOB Format! Use DD-MM-YYYY</h3>");
            return; // 🔥 stop execution
        }

        /* PHOTO */

        Part filePart = request.getPart("photo");

        String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") +
                File.separator + "images" + File.separator + "teachers";

        File dir = new File(uploadPath);

        if (!dir.exists()) {
            dir.mkdirs();
        }

        filePart.write(uploadPath + File.separator + fileName);

        String photoPath = "images/teachers/" + fileName;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy",
                    "root",
                    "Zakir@123");

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO teachers(full_name,gender,phone,email,hire_date,qualification,salary,bank_account,ifsc_code,address,photo,dob,subject_specialization,experience,emergency_contact) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)",
                    Statement.RETURN_GENERATED_KEYS);

            ps.setString(1, name);
            ps.setString(2, gender);
            ps.setString(3, phone);
            ps.setString(4, email);
            ps.setString(5, hireDate);
            ps.setString(6, qualification);
            ps.setString(7, salary);
            ps.setString(8, bank);
            ps.setString(9, ifsc);
            ps.setString(10, address);
            ps.setString(11, photoPath);
            ps.setDate(12, sqlDOB); // ✅ fixed
            ps.setString(13, subject);
            ps.setString(14, experience);
            ps.setString(15, emergency);

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();

            int teacherId = 0;

            if (rs.next()) {
                teacherId = rs.getInt(1);
            }

            String employeeId = String.format("HATCHR%02d", teacherId);
            String password = dob;

            PreparedStatement ps2 = con.prepareStatement(
                    "UPDATE teachers SET username=?,password=? WHERE teacher_id=?");

            ps2.setString(1, employeeId);
            ps2.setString(2, password);
            ps2.setInt(3, teacherId);

            ps2.executeUpdate();

            response.sendRedirect("admin/teacher_success.jsp?id=" + employeeId);

            con.close();

        } catch (Exception e) {
            e.printStackTrace();

            // 🔥 SHOW ERROR ON SCREEN (NO MORE BLANK PAGE)
            response.getWriter().println("<h2>Error: " + e.getMessage() + "</h2>");
        }
    }
}