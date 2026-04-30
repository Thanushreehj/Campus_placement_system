package com.placement.admin;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/admin/approve-company")
public class ApproveCompanyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        int     companyId = Integer.parseInt(req.getParameter("companyId"));
        boolean approve   = "true".equals(req.getParameter("approve"));

        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE companies SET approved = ? WHERE company_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setBoolean(1, approve);
            ps.setInt(2, companyId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        res.sendRedirect(req.getContextPath() + "/admin/dashboard");
    }
}
