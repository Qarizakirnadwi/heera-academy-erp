package com.heera;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.sql.*;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;

public class ReportCardPDFServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.reset();
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "inline; filename=report_card.pdf");

        OutputStream out = response.getOutputStream();
        Document document = null;

        try {

            document = new Document(PageSize.A4, 40, 40, 40, 40);
            PdfWriter.getInstance(document, out);
            document.open();

            Font titleFont = new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD);
            Font normal = new Font(Font.FontFamily.HELVETICA, 12);

            // ================= HEADER =================
            PdfPTable header = new PdfPTable(2);
            header.setWidthPercentage(100);
            header.setWidths(new int[] { 1, 4 });

            String logoPath = getServletContext().getRealPath("/images/logo.png");

            Image logo = null;
            try {
                logo = Image.getInstance(logoPath);
                logo.scaleToFit(60, 60);
            } catch (Exception e) {
            }

            PdfPCell logoCell = new PdfPCell();
            if (logo != null)
                logoCell.addElement(logo);
            logoCell.setBorder(Rectangle.NO_BORDER);

            Paragraph school = new Paragraph(
                    "HEERA ACADEMY INTERMEDIATE SCHOOL\nStudent Report Card",
                    titleFont);

            PdfPCell textCell = new PdfPCell(school);
            textCell.setBorder(Rectangle.NO_BORDER);
            textCell.setVerticalAlignment(Element.ALIGN_MIDDLE);

            header.addCell(logoCell);
            header.addCell(textCell);

            document.add(header);
            document.add(new Paragraph("\n"));

            // ================= DB =================
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/heera_academy",
                    "root",
                    "Zakir@123");

            String idParam = request.getParameter("id");
            String examName = request.getParameter("exam_name");

            if (idParam == null || examName == null) {
                document.add(new Paragraph("Invalid Request (ID or Exam Missing)"));
                document.close();
                return;
            }

            int studentId = Integer.parseInt(idParam);

            // ================= STUDENT INFO =================
            PreparedStatement ps1 = con.prepareStatement(
                    "SELECT s.full_name, s.admission_number, s.photo_name, c.class_name, sec.section_name " +
                            "FROM students s " +
                            "LEFT JOIN enrollments e ON s.student_id = e.student_id " +
                            "LEFT JOIN classes c ON e.class_id = c.class_id " +
                            "LEFT JOIN sections sec ON e.section_id = sec.section_id " +
                            "WHERE s.student_id=?");

            ps1.setInt(1, studentId);
            ResultSet rs = ps1.executeQuery();

            String name = "", adm = "", photo = "", className = "", sectionName = "NA";

            if (rs.next()) {
                name = rs.getString("full_name");
                adm = rs.getString("admission_number");
                photo = rs.getString("photo_name");
                className = rs.getString("class_name");
                sectionName = rs.getString("section_name");
            }

            // ================= PHOTO + DETAILS =================
            PdfPTable info = new PdfPTable(2);
            info.setWidthPercentage(100);
            info.setWidths(new int[] { 1, 3 });

            String imgPath = getServletContext().getRealPath("/images/" + photo);

            Image img = null;
            try {
                img = Image.getInstance(imgPath);
                img.scaleToFit(100, 120);
            } catch (Exception e) {
            }

            PdfPCell imgCell = new PdfPCell();
            if (img != null)
                imgCell.addElement(img);
            imgCell.setBorder(Rectangle.BOX);

            Paragraph details = new Paragraph(
                    "Name: " + name + "\n" +
                            "Admission No: " + adm + "\n" +
                            "Class: " + className + "\n" +
                            "Section: " + (sectionName != null ? sectionName : "NA") + "\n" +
                            "Exam: " + examName,
                    normal);

            PdfPCell detailCell = new PdfPCell(details);
            detailCell.setBorder(Rectangle.NO_BORDER);

            info.addCell(imgCell);
            info.addCell(detailCell);

            document.add(info);
            document.add(new Paragraph("\n"));

            // ================= MARKS =================
            PdfPTable table = new PdfPTable(3);
            table.setWidthPercentage(100);

            table.addCell("Subject");
            table.addCell("Marks");
            table.addCell("Total");

            PreparedStatement ps2 = con.prepareStatement(
                    "SELECT sub.subject_name, m.marks_obtained, m.total_marks " +
                            "FROM marks m " +
                            "JOIN subjects sub ON m.subject_id = sub.subject_id " +
                            "JOIN enrollments e ON m.enrollment_id = e.enrollment_id " +
                            "JOIN exams ex ON m.exam_id = ex.exam_id " +
                            "WHERE e.student_id=? AND ex.exam_name=?");

            ps2.setInt(1, studentId);
            ps2.setString(2, examName);

            ResultSet rs2 = ps2.executeQuery();

            int totalObtained = 0;
            int totalMarks = 0;
            boolean hasData = false;

            while (rs2.next()) {
                hasData = true;

                int obt = rs2.getInt("marks_obtained");
                int tot = rs2.getInt("total_marks");

                totalObtained += obt;
                totalMarks += tot;

                table.addCell(rs2.getString("subject_name"));
                table.addCell(String.valueOf(obt));
                table.addCell(String.valueOf(tot));
            }

            if (!hasData) {
                table.addCell("No Data");
                table.addCell("-");
                table.addCell("-");
            }

            table.addCell("Total");
            table.addCell(String.valueOf(totalObtained));
            table.addCell(String.valueOf(totalMarks));

            document.add(table);
            document.add(new Paragraph("\n"));

            // ================= RESULT =================
            double percentage = (totalMarks > 0) ? (totalObtained * 100.0 / totalMarks) : 0;

            String grade = "Fail";
            if (percentage >= 90)
                grade = "A+";
            else if (percentage >= 80)
                grade = "A";
            else if (percentage >= 70)
                grade = "B";
            else if (percentage >= 60)
                grade = "C";
            else if (percentage >= 50)
                grade = "D";

            document.add(new Paragraph("Percentage: " + String.format("%.2f", percentage) + "%", normal));
            document.add(new Paragraph("Grade: " + grade, normal));

            document.add(new Paragraph("\n\n"));

            // ================= SIGNATURE =================
            PdfPTable sign = new PdfPTable(2);
            sign.setWidthPercentage(100);

            PdfPCell s1 = new PdfPCell(new Phrase("Class Teacher Signature"));
            PdfPCell s2 = new PdfPCell(new Phrase("Principal Signature"));

            s1.setBorder(Rectangle.NO_BORDER);
            s2.setBorder(Rectangle.NO_BORDER);

            sign.addCell(s1);
            sign.addCell(s2);

            document.add(sign);

            document.close();
            out.flush();

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (document != null && document.isOpen()) {
                document.close();
            }
            out.close();
        }
    }
}