<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register — Campus Placement</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f0f4f8;
            display: flex; align-items: center; justify-content: center;
            min-height: 100vh;
        }
        .card {
            background: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            width: 100%; max-width: 440px;
        }
        h2 { text-align: center; margin-bottom: 6px; color: #1a202c; }
        .subtitle { text-align: center; color: #718096; font-size: 14px; margin-bottom: 24px; }
        label { display: block; font-size: 13px; font-weight: 600; color: #4a5568; margin-bottom: 4px; }
        input, select {
            width: 100%; padding: 10px 14px;
            border: 1px solid #cbd5e0; border-radius: 8px;
            font-size: 14px; margin-bottom: 16px;
            outline: none; transition: border 0.2s;
        }
        input:focus, select:focus { border-color: #4299e1; }
        button {
            width: 100%; padding: 12px;
            background: #3182ce; color: #fff;
            border: none; border-radius: 8px;
            font-size: 15px; font-weight: 600;
            cursor: pointer; transition: background 0.2s;
        }
        button:hover { background: #2b6cb0; }
        .footer { text-align: center; margin-top: 16px; font-size: 13px; color: #718096; }
        .footer a { color: #3182ce; text-decoration: none; }
        .error {
            background: #fff5f5; color: #c53030;
            border: 1px solid #feb2b2; border-radius: 8px;
            padding: 10px 14px; margin-bottom: 16px; font-size: 13px;
        }
        .success {
            background: #f0fff4; color: #276749;
            border: 1px solid #9ae6b4; border-radius: 8px;
            padding: 10px 14px; margin-bottom: 16px; font-size: 13px;
        }
    </style>
</head>
<body>
<div class="card">
    <h2>🎓 Campus Placement</h2>
    <p class="subtitle">Create your account</p>

    <!-- Show error or success messages from Servlet -->
    <% String error = (String) request.getAttribute("error"); %>
    <% String success = (String) request.getAttribute("success"); %>
    <% if (error != null) { %><div class="error"><%= error %></div><% } %>
    <% if (success != null) { %><div class="success"><%= success %></div><% } %>

    <form action="register" method="post">
        <label>Full Name</label>
        <input type="text" name="name" placeholder="Your full name" required />

        <label>Email</label>
        <input type="email" name="email" placeholder="you@email.com" required />

        <label>Password</label>
        <input type="password" name="password" placeholder="Min 6 characters" required />

        <label>Register As</label>
        <select name="role" required>
            <option value="">-- Select Role --</option>
            <option value="student">Student</option>
            <option value="company">Company / HR</option>
        </select>

        <button type="submit">Create Account</button>
    </form>

    <div class="footer">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>
</div>
</body>
</html>
