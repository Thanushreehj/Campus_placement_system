package com.placement.company;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/company/update-status")
public class UpdateStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"company".equals(session.getAttribute("userRole"))) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        int    applicationId = Integer.parseInt(req.getParameter("applicationId"));
        String newStatus     = req.getParameter("status");

        // Validate allowed status values
        if (!newStatus.matches("applied|shortlisted|selected|rejected")) {
            res.sendRedirect(req.getContextPath() + "/company/dashboard");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE applications SET status = ? WHERE application_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, newStatus);
            ps.setInt(2, applicationId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        res.sendRedirect(req.getContextPath() + "/company/dashboard");
    }
}
