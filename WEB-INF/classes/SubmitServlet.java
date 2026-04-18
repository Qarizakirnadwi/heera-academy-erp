import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.MultipartConfig;
import java.sql.*;

@MultipartConfig

public class SubmitServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        // 1. Get file part
        Part filePart = request.getPart("photo");

        // 2. Get original file name
        String fileName = filePart.getSubmittedFileName();

        // 3. Generate unique file name
        String uniqueFileName = System.currentTimeMillis() + "_" + fileName;

        // 4. Get path of images folder
        String uploadPath = getServletContext().getRealPath("") + File.separator + "images";

        // 5. Create folder if not exists
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        // 6. Save file
        filePart.write(uploadPath + File.separator + uniqueFileName);

        // Getting all parameters
        String full_name = request.getParameter("full_name");
        String dob = request.getParameter("dob");
        String age = request.getParameter("age");
        String gender = request.getParameter("gender");
        String blood_group = request.getParameter("blood_group");
        String mother_tongue = request.getParameter("mother_tongue");
        String religion = request.getParameter("religion");
        String caste = request.getParameter("caste");
        String nationality = request.getParameter("nationality");
        String aadhaar = request.getParameter("aadhaar");
        String father_name = request.getParameter("father_name");
        String father_occupation = request.getParameter("father_occupation");
        String father_qualification = request.getParameter("father_qualification");
        String father_income = request.getParameter("father_income");
        String mother_name = request.getParameter("mother_name");
        String mother_occupation = request.getParameter("mother_occupation");
        String mother_qualification = request.getParameter("mother_qualification");
        String mother_contact = request.getParameter("mother_contact");
        String mother_whatsapp = request.getParameter("mother_whatsapp");
        String village = request.getParameter("village");
        String post_office = request.getParameter("post_office");
        String police_station = request.getParameter("police_station");
        String district = request.getParameter("district");
        String state = request.getParameter("state");
        String pin_code = request.getParameter("pin_code");
        String contact_number = request.getParameter("contact_number");
        String whatsapp_number = request.getParameter("whatsapp_number");
        String previous_school_name = request.getParameter("previous_school_name");
        String previous_school_address = request.getParameter("previous_school_address");
        String previous_class = request.getParameter("previous_class");
        String reason_for_leaving = request.getParameter("reason_for_leaving");
        String class_id = request.getParameter("class_id");
        String bank_name = request.getParameter("bank_name");
        String branch_name = request.getParameter("branch_name");
        String account_number = request.getParameter("account_number");
        String ifsc_code = request.getParameter("ifsc_code");
        String account_holder_name = request.getParameter("account_holder_name");
        String declarationValue = request.getParameter("declaration");
        int declaration = (declarationValue != null) ? 1 : 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy",
                    "root",
                    "Zakir@123");

            String query = "INSERT INTO students (full_name, dob, age, gender, blood_group, mother_tongue, religion, caste, nationality, aadhaar, father_name, father_occupation, father_qualification, father_income, mother_name, mother_occupation, mother_qualification, mother_contact, mother_whatsapp, village, post_office, police_station, district, state, pin_code, whatsapp_number, previous_school_name, previous_school_address, previous_class, reason_for_leaving, class_id, bank_name, branch_name, account_number, ifsc_code, account_holder_name, declaration, photo_name, contact_number, admission_date) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?, ?, CURDATE())";

            PreparedStatement ps = con.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);

            ps.setString(1, full_name);
            ps.setString(2, dob);
            ps.setString(3, age);
            ps.setString(4, gender);
            ps.setString(5, blood_group);
            ps.setString(6, mother_tongue);
            ps.setString(7, religion);
            ps.setString(8, caste);
            ps.setString(9, nationality);
            ps.setString(10, aadhaar);
            ps.setString(11, father_name);
            ps.setString(12, father_occupation);
            ps.setString(13, father_qualification);
            ps.setString(14, father_income);
            ps.setString(15, mother_name);
            ps.setString(16, mother_occupation);
            ps.setString(17, mother_qualification);
            ps.setString(18, mother_contact);
            ps.setString(19, mother_whatsapp);
            ps.setString(20, village);
            ps.setString(21, post_office);
            ps.setString(22, police_station);
            ps.setString(23, district);
            ps.setString(24, state);
            ps.setString(25, pin_code);
            ps.setString(26, whatsapp_number);
            ps.setString(27, previous_school_name);
            ps.setString(28, previous_school_address);
            ps.setString(29, previous_class);
            ps.setString(30, reason_for_leaving);
            ps.setInt(31, Integer.parseInt(class_id));
            ps.setString(32, bank_name);
            ps.setString(33, branch_name);
            ps.setString(34, account_number);
            ps.setString(35, ifsc_code);
            ps.setString(36, account_holder_name);
            ps.setInt(37, declaration);
            ps.setString(38, uniqueFileName);
            ps.setString(39, contact_number);

            int result = ps.executeUpdate();

            if (result > 0) {

                ResultSet rs = ps.getGeneratedKeys();

                int studentId = 0;

                if (rs.next()) {
                    studentId = rs.getInt(1);
                }

                String admissionNumber = "HA-2026-" + String.format("%03d", studentId);

                PreparedStatement ps2 = con.prepareStatement(
                        "UPDATE students SET admission_number=? WHERE student_id=?");

                ps2.setString(1, admissionNumber);
                ps2.setInt(2, studentId);

                ps2.executeUpdate();

                // 🔥 YAHI ADD KIYA
                PreparedStatement ps3 = con.prepareStatement(
                        "INSERT INTO enrollments (student_id, class_id, section_id, status) VALUES (?, ?, NULL, 'active')");

                ps3.setInt(1, studentId);
                ps3.setInt(2, Integer.parseInt(class_id));

                ps3.executeUpdate();

                response.sendRedirect("display.jsp?id=" + studentId);
            } else {
                out.println("<h2>Error Saving Data ❌</h2>");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace(out);
        }
    }
}