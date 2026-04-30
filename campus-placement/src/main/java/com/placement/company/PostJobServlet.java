package com.placement.company;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/company/post-job")
public class PostJobServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"company".equals(session.getAttribute("userRole"))) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        String title           = req.getParameter("title").trim();
        String description     = req.getParameter("description").trim();
        String eligibilityStr  = req.getParameter("eligibilityCgpa");
        String location        = req.getParameter("location").trim();
        String packageStr      = req.getParameter("packageLpa");
        String deadline        = req.getParameter("deadline");

        try (Connection con = DBConnection.getConnection()) {

            // Get company_id from user_id
            String compSQL = "SELECT company_id, approved FROM companies WHERE user_id = ?";
            PreparedStatement compPs = con.prepareStatement(compSQL);
            compPs.setInt(1, userId);
            ResultSet rs = compPs.executeQuery();

            if (!rs.next() || !rs.getBoolean("approved")) {
                // Company not approved yet
                res.sendRedirect(req.getContextPath() + "/company/dashboard");
                return;
            }

            int companyId = rs.getInt("company_id");
            double eligibility = eligibilityStr.isEmpty() ? 0.0 : Double.parseDouble(eligibilityStr);
            double packageLpa  = packageStr.isEmpty()     ? 0.0 : Double.parseDouble(packageStr);

            String insertSQL = """
                INSERT INTO job_postings
                  (company_id, title, description, eligibility_cgpa, location, package_lpa, deadline)
                VALUES (?, ?, ?, ?, ?, ?, ?)
            """;
            PreparedStatement insertPs = con.prepareStatement(insertSQL);
            insertPs.setInt(1, companyId);
            insertPs.setString(2, title);
            insertPs.setString(3, description);
            insertPs.setDouble(4, eligibility);
            insertPs.setString(5, location);
            insertPs.setDouble(6, packageLpa);
            insertPs.setString(7, deadline);
            insertPs.executeUpdate();

        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
        }

        res.sendRedirect(req.getContextPath() + "/company/dashboard");
    }
}
