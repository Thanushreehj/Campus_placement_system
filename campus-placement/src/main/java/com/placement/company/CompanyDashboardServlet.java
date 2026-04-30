package com.placement.company;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/company/dashboard")
public class CompanyDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"company".equals(session.getAttribute("userRole"))) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        try (Connection con = DBConnection.getConnection()) {

            // ── 1. Company profile ────────────────────────────────
            String compSQL = "SELECT * FROM companies WHERE user_id = ?";
            PreparedStatement ps = con.prepareStatement(compSQL);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            Map<String, Object> company = new HashMap<>();
            int companyId = -1;

            if (rs.next()) {
                companyId = rs.getInt("company_id");
                company.put("companyId",   companyId);
                company.put("companyName", rs.getString("company_name"));
                company.put("industry",    rs.getString("industry"));
                company.put("website",     rs.getString("website"));
                company.put("approved",    rs.getBoolean("approved"));
            }
            req.setAttribute("company", company);

            // ── 2. Job postings ───────────────────────────────────
            List<Map<String, Object>> jobs = new ArrayList<>();
            if (companyId != -1) {
                String jobSQL = "SELECT * FROM job_postings WHERE company_id = ? ORDER BY posted_at DESC";
                PreparedStatement jobPs = con.prepareStatement(jobSQL);
                jobPs.setInt(1, companyId);
                ResultSet jobRs = jobPs.executeQuery();
                while (jobRs.next()) {
                    Map<String, Object> job = new HashMap<>();
                    job.put("jobId",           jobRs.getInt("job_id"));
                    job.put("title",           jobRs.getString("title"));
                    job.put("description",     jobRs.getString("description"));
                    job.put("eligibilityCgpa", jobRs.getDouble("eligibility_cgpa"));
                    job.put("location",        jobRs.getString("location"));
                    job.put("packageLpa",      jobRs.getDouble("package_lpa"));
                    job.put("deadline",        jobRs.getString("deadline"));
                    job.put("isActive",        jobRs.getBoolean("is_active"));
                    job.put("postedAt",        jobRs.getString("posted_at"));
                    jobs.add(job);
                }
            }
            req.setAttribute("jobs", jobs);

            // ── 3. Applicants ─────────────────────────────────────
            List<Map<String, Object>> applicants = new ArrayList<>();
            if (companyId != -1) {
                String appSQL = """
                    SELECT a.application_id, a.status, a.applied_at, a.resume_path,
                           u.name AS student_name, u.email,
                           sp.branch, sp.cgpa, sp.skills,
                           jp.title AS job_title, jp.job_id
                    FROM applications a
                    JOIN student_profiles sp ON a.student_id = sp.profile_id
                    JOIN users u ON sp.user_id = u.user_id
                    JOIN job_postings jp ON a.job_id = jp.job_id
                    WHERE jp.company_id = ?
                    ORDER BY a.applied_at DESC
                """;
                PreparedStatement appPs = con.prepareStatement(appSQL);
                appPs.setInt(1, companyId);
                ResultSet appRs = appPs.executeQuery();
                while (appRs.next()) {
                    Map<String, Object> app = new HashMap<>();
                    app.put("applicationId", appRs.getInt("application_id"));
                    app.put("status",        appRs.getString("status"));
                    app.put("appliedAt",     appRs.getString("applied_at"));
                    app.put("resumePath",    appRs.getString("resume_path"));
                    app.put("studentName",   appRs.getString("student_name"));
                    app.put("email",         appRs.getString("email"));
                    app.put("branch",        appRs.getString("branch"));
                    app.put("cgpa",          appRs.getDouble("cgpa"));
                    app.put("skills",        appRs.getString("skills"));
                    app.put("jobTitle",      appRs.getString("job_title"));
                    app.put("jobId",         appRs.getInt("job_id"));
                    applicants.add(app);
                }
            }
            req.setAttribute("applicants", applicants);

            req.getRequestDispatcher("/company/dashboard.jsp").forward(req, res);

        } catch (SQLException e) {
            e.printStackTrace();
            res.sendRedirect(req.getContextPath() + "/login.jsp");
        }
    }
}
