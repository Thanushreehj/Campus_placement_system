package com.placement.student;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/student/update-profile")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"student".equals(session.getAttribute("userRole"))) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        int userId         = (int) session.getAttribute("userId");
        String branch      = req.getParameter("branch");
        String cgpaStr     = req.getParameter("cgpa");
        String gradYearStr = req.getParameter("graduationYear");
        String skills      = req.getParameter("skills");

        try (Connection con = DBConnection.getConnection()) {
            double cgpa     = Double.parseDouble(cgpaStr);
            int gradYear    = Integer.parseInt(gradYearStr);

            String sql = """
                UPDATE student_profiles
                SET branch = ?, cgpa = ?, graduation_year = ?, skills = ?
                WHERE user_id = ?
            """;
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, branch);
            ps.setDouble(2, cgpa);
            ps.setInt(3, gradYear);
            ps.setString(4, skills);
            ps.setInt(5, userId);
            ps.executeUpdate();

        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
        }

        res.sendRedirect(req.getContextPath() + "/student/dashboard");
    }
}
