package com.placement.student;

import com.placement.util.DBConnection;
import com.placement.util.PlacementPredictor;
import com.placement.util.DeadlineUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/student/dashboard")
public class StudentDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"student".equals(session.getAttribute("userRole"))) {
            res.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        try (Connection con = DBConnection.getConnection()) {

            // ── 1. Student profile ────────────────────────────────
            String profileSQL = "SELECT * FROM student_profiles WHERE user_id = ?";
            PreparedStatement ps = con.prepareStatement(profileSQL);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            Map<String, Object> profile = new HashMap<>();
            int profileId = -1;
            if (rs.next()) {
                profileId = rs.getInt("profile_id");
                profile.put("profileId",      profileId);
                profile.put("branch",         rs.getString("branch"));
                profile.put("cgpa",           rs.getDouble("cgpa"));
                profile.put("graduationYear", rs.getInt("graduation_year"));
                profile.put("resumePath",     rs.getString("resume_path"));
                profile.put("skills",         rs.getString("skills"));
            }
            req.setAttribute("profile", profile);

            // ── 2. Active job postings ────────────────────────────
            String jobSQL = """
                SELECT jp.*, c.company_name
                FROM job_postings jp
                JOIN companies c ON jp.company_id = c.company_id
                WHERE jp.is_active = true
                  AND jp.deadline >= CURDATE()
                  AND c.approved = true
                ORDER BY jp.posted_at DESC
            """;
            ResultSet jobRs = con.prepareStatement(jobSQL).executeQuery();

            List<Map<String, Object>> jobs = new ArrayList<>();
            while (jobRs.next()) {
                Map<String, Object> job = new HashMap<>();
                job.put("jobId",           jobRs.getInt("job_id"));
                job.put("title",           jobRs.getString("title"));
                job.put("companyName",     jobRs.getString("company_name"));
                job.put("description",     jobRs.getString("description"));
                job.put("eligibilityCgpa", jobRs.getDouble("eligibility_cgpa"));
                job.put("location",        jobRs.getString("location"));
                job.put("packageLpa",      jobRs.getDouble("package_lpa"));
                job.put("deadline",        jobRs.getString("deadline"));

                // ── Placement Predictor score ─────────────────────
                int matchScore = PlacementPredictor.getMatchScore(profile, job);
                job.put("matchScore",      matchScore);
                job.put("matchLabel",      PlacementPredictor.getScoreLabel(matchScore));
                job.put("matchColor",      PlacementPredictor.getScoreColor(matchScore));

                // ── Deadline Countdown ────────────────────────────
                job.put("deadlineLabel",   DeadlineUtil.getCountdown(job.get("deadline")));
                job.put("deadlineCss",     DeadlineUtil.getCssClass(job.get("deadline")));
                job.put("daysLeft",        DeadlineUtil.getDaysLeft(job.get("deadline")));

                jobs.add(job);
            }

            // Sort: highest match score first
            jobs.sort((a, b) -> (int) b.get("matchScore") - (int) a.get("matchScore"));

            req.setAttribute("jobs", jobs);

            // ── 3. Student's applications ─────────────────────────
            List<Map<String, Object>> applications = new ArrayList<>();
            if (profileId != -1) {
                String appSQL = """
                    SELECT a.application_id, a.status, a.applied_at,
                           jp.title, c.company_name
                    FROM applications a
                    JOIN job_postings jp ON a.job_id = jp.job_id
                    JOIN companies c ON jp.company_id = c.company_id
                    WHERE a.student_id = ?
                    ORDER BY a.applied_at DESC
                """;
                PreparedStatement appPs = con.prepareStatement(appSQL);
                appPs.setInt(1, profileId);
                ResultSet appRs = appPs.executeQuery();
                while (appRs.next()) {
                    Map<String, Object> app = new HashMap<>();
                    app.put("applicationId", appRs.getInt("application_id"));
                    app.put("status",        appRs.getString("status"));
                    app.put("appliedAt",     appRs.getString("applied_at"));
                    app.put("jobTitle",      appRs.getString("title"));
                    app.put("companyName",   appRs.getString("company_name"));
                    applications.add(app);
                }
            }
            req.setAttribute("applications", applications);

            // ── 4. Already applied job IDs ────────────────────────
            Set<Integer> appliedJobIds = new HashSet<>();
            if (profileId != -1) {
                String appliedSQL = "SELECT job_id FROM applications WHERE student_id = ?";
                PreparedStatement aPs = con.prepareStatement(appliedSQL);
                aPs.setInt(1, profileId);
                ResultSet aRs = aPs.executeQuery();
                while (aRs.next()) appliedJobIds.add(aRs.getInt("job_id"));
            }
            req.setAttribute("appliedJobIds", appliedJobIds);

            req.getRequestDispatcher("/student/dashboard.jsp").forward(req, res);

        } catch (SQLException e) {
            e.printStackTrace();
            res.sendRedirect(req.getContextPath() + "/index.jsp");
        }
    }
}
