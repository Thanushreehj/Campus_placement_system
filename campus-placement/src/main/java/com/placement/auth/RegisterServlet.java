package com.placement.auth;

import com.placement.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("index.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String name     = req.getParameter("name").trim();
        String email    = req.getParameter("email").trim().toLowerCase();
        String password = req.getParameter("password");
        String role     = req.getParameter("role");

        // ── Validation ────────────────────────────────────────────
        if (name.isEmpty() || email.isEmpty() || password.isEmpty() || role == null || role.isEmpty()) {
            req.setAttribute("error", "All fields are required.");
            req.getRequestDispatcher("index.jsp").forward(req, res);
            return;
        }
        if (password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            req.getRequestDispatcher("index.jsp").forward(req, res);
            return;
        }

        String hashedPassword = sha256(password);

        try (Connection con = DBConnection.getConnection()) {

            // Check duplicate email
            String checkSQL = "SELECT user_id FROM users WHERE email = ?";
            PreparedStatement checkStmt = con.prepareStatement(checkSQL);
            checkStmt.setString(1, email);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                req.setAttribute("error", "An account with this email already exists.");
                req.getRequestDispatcher("index.jsp").forward(req, res);
                return;
            }

            // Insert user
            String insertSQL = "INSERT INTO users (name, email, password_hash, role) VALUES (?, ?, ?, ?)";
            PreparedStatement insertStmt = con.prepareStatement(insertSQL, PreparedStatement.RETURN_GENERATED_KEYS);
            insertStmt.setString(1, name);
            insertStmt.setString(2, email);
            insertStmt.setString(3, hashedPassword);
            insertStmt.setString(4, role);
            insertStmt.executeUpdate();

            ResultSet keys = insertStmt.getGeneratedKeys();
            if (keys.next()) {
                int userId = keys.getInt(1);

                if (role.equals("company")) {
                    String companySQL = "INSERT INTO companies (user_id, company_name, approved) VALUES (?, ?, false)";
                    PreparedStatement compStmt = con.prepareStatement(companySQL);
                    compStmt.setInt(1, userId);
                    compStmt.setString(2, name);
                    compStmt.executeUpdate();
                }

                if (role.equals("student")) {
                    String profileSQL = "INSERT INTO student_profiles (user_id, branch, cgpa, graduation_year) VALUES (?, ?, ?, ?)";
                    PreparedStatement profStmt = con.prepareStatement(profileSQL);
                    profStmt.setInt(1, userId);
                    profStmt.setString(2, "Not set");
                    profStmt.setDouble(3, 0.0);
                    profStmt.setInt(4, 2025);
                    profStmt.executeUpdate();
                }
            }

            req.setAttribute("success", "Account created! You can now login.");
            req.getRequestDispatcher("index.jsp").forward(req, res);

        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Database error: " + e.getMessage());
            req.getRequestDispatcher("index.jsp").forward(req, res);
        }
    }

    private String sha256(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(input.getBytes());
            StringBuilder hex = new StringBuilder();
            for (byte b : hash) hex.append(String.format("%02x", b));
            return hex.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 not available", e);
        }
    }
}
