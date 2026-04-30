package com.placement.student;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.*;
import java.sql.*;

@WebServlet("/student/upload-resume")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,      // 1 MB
    maxFileSize       = 5 * 1024 * 1024,  // 5 MB max
    maxRequestSize    = 10 * 1024 * 1024  // 10 MB total
)
public class ResumeUploadServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"student".equals(session.getAttribute("userRole"))) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        Part filePart = req.getPart("resume");

        if (filePart == null || filePart.getSize() == 0) {
            res.sendRedirect(req.getContextPath() + "/student/dashboard");
            return;
        }

        // ── Save file to /uploads/ inside webapp ──────────────────
        String uploadDir = getServletContext().getRealPath("/uploads/");
        File dir = new File(uploadDir);
        if (!dir.exists()) dir.mkdirs();

        String fileName  = "resume_" + userId + "_" + System.currentTimeMillis() + ".pdf";
        String filePath  = uploadDir + File.separator + fileName;

        try (InputStream input = filePart.getInputStream();
             FileOutputStream output = new FileOutputStream(filePath)) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = input.read(buffer)) != -1) {
                output.write(buffer, 0, bytesRead);
            }
        }

        // ── Save relative path to DB ──────────────────────────────
        String relativePath = "uploads/" + fileName;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE student_profiles SET resume_path = ? WHERE user_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, relativePath);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        res.sendRedirect(req.getContextPath() + "/student/dashboard");
    }
}
