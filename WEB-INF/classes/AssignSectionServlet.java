import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AssignSectionServlet")

public class AssignSectionServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int studentId = Integer.parseInt(request.getParameter("student_id"));
        int sectionId = Integer.parseInt(request.getParameter("section_id"));

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy", "root", "Zakir@123");

            PreparedStatement ps = con.prepareStatement(
                    "UPDATE students SET section_id=? WHERE student_id=?");

            ps.setInt(1, sectionId);
            ps.setInt(2, studentId);

            ps.executeUpdate();

            response.sendRedirect("admin/assignSection.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

}