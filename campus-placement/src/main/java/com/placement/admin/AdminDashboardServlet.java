package com.placement.admin;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {

            // ── 1. Stats counts ───────────────────────────────────
            Map<String, Integer> stats = new HashMap<>();
            stats.put("totalStudents",  count(con, "SELECT COUNT(*) FROM users WHERE role='student'"));
            stats.put("totalCompanies", count(con, "SELECT COUNT(*) FROM companies"));
            stats.put("pendingCompanies", count(con, "SELECT COUNT(*) FROM companies WHERE approved=false"));
            stats.put("totalJobs",      count(con, "SELECT COUNT(*) FROM job_postings"));
            stats.put("totalApps",      count(con, "SELECT COUNT(*) FROM applications"));
            req.setAttribute("stats", stats);

            // ── 2. All students ───────────────────────────────────
            List<Map<String, Object>> students = new ArrayList<>();
            String stuSQL = """
                SELECT u.user_id, u.name, u.email, u.created_at,
                       sp.branch, sp.cgpa, sp.graduation_year, sp.resume_path
                FROM users u
                LEFT JOIN student_profiles sp ON u.user_id = sp.user_id
                WHERE u.role = 'student'
                ORDER BY u.created_at DESC
            """;
            ResultSet stuRs = con.prepareStatement(stuSQL).executeQuery();
            while (stuRs.next()) {
                Map<String, Object> s = new HashMap<>();
                s.put("userId",         stuRs.getInt("user_id"));
                s.put("name",           stuRs.getString("name"));
                s.put("email",          stuRs.getString("email"));
                s.put("createdAt",      stuRs.getString("created_at"));
                s.put("branch",         stuRs.getString("branch"));
                s.put("cgpa",           stuRs.getDouble("cgpa"));
                s.put("graduationYear", stuRs.getInt("graduation_year"));
                s.put("resumePath",     stuRs.getString("resume_path"));
                students.add(s);
            }
            req.setAttribute("students", students);

            // ── 3. All companies ──────────────────────────────────
            List<Map<String, Object>> companies = new ArrayList<>();
            String compSQL = """
                SELECT c.company_id, c.company_name, c.industry, c.website, c.approved,
                       u.user_id, u.name, u.email, u.created_at
                FROM companies c
                JOIN users u ON c.user_id = u.user_id
                ORDER BY c.approved ASC, u.created_at DESC
            """;
            ResultSet compRs = con.prepareStatement(compSQL).executeQuery();
            while (compRs.next()) {
                Map<String, Object> c = new HashMap<>();
                c.put("companyId",   compRs.getInt("company_id"));
                c.put("companyName", compRs.getString("company_name"));
                c.put("industry",    compRs.getString("industry"));
                c.put("website",     compRs.getString("website"));
                c.put("approved",    compRs.getBoolean("approved"));
                c.put("userId",      compRs.getInt("user_id"));
                c.put("email",       compRs.getString("email"));
                c.put("createdAt",   compRs.getString("created_at"));
                companies.add(c);
            }
            req.setAttribute("companies", companies);

            // ── 4. All job postings ───────────────────────────────
            List<Map<String, Object>> jobs = new ArrayList<>();
            String jobSQL = """
                SELECT jp.job_id, jp.title, jp.deadline, jp.is_active, jp.posted_at,
                       jp.package_lpa, jp.location,
                       c.company_name
                FROM job_postings jp
                JOIN companies c ON jp.company_id = c.company_id
                ORDER BY jp.posted_at DESC
            """;
            ResultSet jobRs = con.prepareStatement(jobSQL).executeQuery();
            while (jobRs.next()) {
                Map<String, Object> j = new HashMap<>();
                j.put("jobId",       jobRs.getInt("job_id"));
                j.put("title",       jobRs.getString("title"));
                j.put("companyName", jobRs.getString("company_name"));
                j.put("deadline",    jobRs.getString("deadline"));
                j.put("isActive",    jobRs.getBoolean("is_active"));
                j.put("postedAt",    jobRs.getString("posted_at"));
                j.put("packageLpa",  jobRs.getDouble("package_lpa"));
                j.put("location",    jobRs.getString("location"));
                jobs.add(j);
            }
            req.setAttribute("jobs", jobs);

            req.getRequestDispatcher("/admin/dashboard.jsp").forward(req, res);

        } catch (SQLException e) {
            e.printStackTrace();
            res.sendRedirect(req.getContextPath() + "/login.jsp");
        }
    }

    private int count(Connection con, String sql) throws SQLException {
        ResultSet rs = con.prepareStatement(sql).executeQuery();
        return rs.next() ? rs.getInt(1) : 0;
    }
}
