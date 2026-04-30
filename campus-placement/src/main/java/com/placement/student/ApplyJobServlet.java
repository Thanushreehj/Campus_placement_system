package com.placement.student;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/student/apply")
public class ApplyJobServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"student".equals(session.getAttribute("userRole"))) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int jobId  = Integer.parseInt(req.getParameter("jobId"));

        try (Connection con = DBConnection.getConnection()) {

            // ── Get student profile_id and resume_path ────────────
            String profileSQL = "SELECT profile_id, resume_path FROM student_profiles WHERE user_id = ?";
            PreparedStatement ps = con.prepareStatement(profileSQL);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                res.sendRedirect(req.getContextPath() + "/student/dashboard");
                return;
            }

            int    profileId  = rs.getInt("profile_id");
            String resumePath = rs.getString("resume_path");

            // ── Insert application (ignore if duplicate) ──────────
            String appSQL = """
                INSERT IGNORE INTO applications (student_id, job_id, status, resume_path)
                VALUES (?, ?, 'applied', ?)
            """;
            PreparedStatement appPs = con.prepareStatement(appSQL);
            appPs.setInt(1, profileId);
            appPs.setInt(2, jobId);
            appPs.setString(3, resumePath);
            appPs.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        res.sendRedirect(req.getContextPath() + "/student/dashboard");
    }
}
