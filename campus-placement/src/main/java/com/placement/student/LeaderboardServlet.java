package com.placement.student;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/leaderboard")
public class LeaderboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {

            String sql = """
                SELECT company_id, company_name, total_jobs,
                       total_applicants, total_selected,
                       avg_package, selection_rate
                FROM company_leaderboard
                ORDER BY total_selected DESC, avg_package DESC
            """;
            ResultSet rs = con.prepareStatement(sql).executeQuery();

            List<Map<String, Object>> leaderboard = new ArrayList<>();
            int rank = 1;
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("rank",           rank++);
                row.put("companyId",      rs.getInt("company_id"));
                row.put("companyName",    rs.getString("company_name"));
                row.put("totalJobs",      rs.getInt("total_jobs"));
                row.put("totalApplicants",rs.getInt("total_applicants"));
                row.put("totalSelected",  rs.getInt("total_selected"));
                row.put("avgPackage",     rs.getDouble("avg_package"));
                row.put("selectionRate",  rs.getDouble("selection_rate"));
                leaderboard.add(row);
            }
            req.setAttribute("leaderboard", leaderboard);
            req.getRequestDispatcher("/leaderboard.jsp").forward(req, res);

        } catch (SQLException e) {
            e.printStackTrace();
            res.sendRedirect(req.getContextPath() + "/login.jsp");
        }
    }
}
