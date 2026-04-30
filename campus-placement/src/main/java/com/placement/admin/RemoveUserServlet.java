package com.placement.admin;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/admin/remove-user")
public class RemoveUserServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        int userId = Integer.parseInt(req.getParameter("userId"));

        // Prevent admin from deleting themselves
        int currentUserId = (int) session.getAttribute("userId");
        if (userId == currentUserId) {
            res.sendRedirect(req.getContextPath() + "/admin/dashboard");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            // CASCADE takes care of profiles, companies, applications
            String sql = "DELETE FROM users WHERE user_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        res.sendRedirect(req.getContextPath() + "/admin/dashboard");
    }
}
