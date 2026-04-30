<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>CampusConnect — Your Career Starts Here</title>
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
<style>
:root {
  --orange: #ff6b35;
  --yellow: #ffd23f;
  --purple: #7c3aed;
  --teal:   #0d9488;
  --pink:   #ec4899;
  --blue:   #3b82f6;
  --green:  #10b981;
  --bg:     #fffbf5;
  --dark:   #1a0a00;
  --card:   #ffffff;
  --muted:  #78716c;
  --border: #e7e5e4;
}

* { box-sizing: border-box; margin: 0; padding: 0; }

body {
  font-family: 'Outfit', sans-serif;
  background: var(--bg);
  color: var(--dark);
  min-height: 100vh;
  overflow-x: hidden;
}

/* ── Background blobs ── */
.bg-blobs {
  position: fixed; inset: 0; z-index: 0; pointer-events: none; overflow: hidden;
}
.blob {
  position: absolute; border-radius: 50%; filter: blur(80px); opacity: 0.18;
  animation: blobFloat 8s ease-in-out infinite;
}
.blob-1 { width: 500px; height: 500px; background: var(--orange); top: -150px; left: -150px; animation-delay: 0s; }
.blob-2 { width: 400px; height: 400px; background: var(--purple); top: 30%; right: -100px; animation-delay: 2s; }
.blob-3 { width: 350px; height: 350px; background: var(--yellow); bottom: -100px; left: 30%; animation-delay: 4s; }
.blob-4 { width: 300px; height: 300px; background: var(--teal); bottom: 10%; left: -80px; animation-delay: 1s; }

@keyframes blobFloat {
  0%, 100% { transform: translateY(0) scale(1); }
  50%       { transform: translateY(-30px) scale(1.05); }
}

/* ── Layout ── */
.page {
  position: relative; z-index: 1;
  display: grid;
  grid-template-columns: 1fr 420px;
  min-height: 100vh;
}

/* ── LEFT — Hero ── */
.hero {
  display: flex; flex-direction: column;
  justify-content: center; padding: 60px 64px;
}

.logo {
  display: flex; align-items: center; gap: 12px;
  margin-bottom: 56px;
}
.logo-icon {
  width: 44px; height: 44px; border-radius: 12px;
  background: linear-gradient(135deg, var(--orange), var(--yellow));
  display: flex; align-items: center; justify-content: center;
  font-size: 22px; box-shadow: 0 4px 14px rgba(255,107,53,0.4);
}
.logo-text {
  font-family: 'Nunito', sans-serif;
  font-size: 22px; font-weight: 900;
  color: var(--dark);
}
.logo-text span { color: var(--orange); }

.hero-tag {
  display: inline-flex; align-items: center; gap: 8px;
  background: rgba(255,107,53,0.1); border: 1.5px solid rgba(255,107,53,0.25);
  color: var(--orange); font-size: 12px; font-weight: 700;
  letter-spacing: 1.5px; text-transform: uppercase;
  padding: 6px 14px; border-radius: 20px;
  width: fit-content; margin-bottom: 24px;
}
.hero-tag::before { content: '●'; font-size: 8px; animation: pulse 1.5s ease-in-out infinite; }
@keyframes pulse { 0%,100%{opacity:1} 50%{opacity:0.3} }

h1 {
  font-family: 'Nunito', sans-serif;
  font-size: clamp(38px, 5vw, 58px);
  font-weight: 900; line-height: 1.1;
  margin-bottom: 20px; color: var(--dark);
}
h1 .highlight {
  position: relative; display: inline-block;
  color: var(--orange);
}
h1 .highlight::after {
  content: '';
  position: absolute; bottom: 2px; left: 0; right: 0;
  height: 8px; background: var(--yellow); opacity: 0.4;
  border-radius: 4px; z-index: -1;
  transform: rotate(-1deg);
}

.hero-desc {
  font-size: 17px; color: var(--muted); line-height: 1.7;
  max-width: 500px; margin-bottom: 44px;
}

/* ── Feature pills ── */
.features {
  display: flex; flex-wrap: wrap; gap: 10px; margin-bottom: 48px;
}
.feature-pill {
  display: flex; align-items: center; gap: 8px;
  background: #fff; border: 1.5px solid var(--border);
  border-radius: 20px; padding: 8px 16px;
  font-size: 13px; font-weight: 600; color: var(--dark);
  box-shadow: 0 2px 8px rgba(0,0,0,0.05);
  animation: fadeUp 0.5s ease both;
}
.feature-pill:nth-child(1) { animation-delay: 0.1s; }
.feature-pill:nth-child(2) { animation-delay: 0.2s; }
.feature-pill:nth-child(3) { animation-delay: 0.3s; }
.feature-pill:nth-child(4) { animation-delay: 0.4s; }
.feature-pill:nth-child(5) { animation-delay: 0.5s; }
.pill-icon {
  width: 24px; height: 24px; border-radius: 8px;
  display: flex; align-items: center; justify-content: center;
  font-size: 13px;
}

/* ── Stats row ── */
.stats-row { display: flex; gap: 32px; }
.stat { text-align: center; }
.stat-num {
  font-family: 'Nunito', sans-serif;
  font-size: 30px; font-weight: 900; color: var(--dark);
}
.stat-label { font-size: 12px; color: var(--muted); font-weight: 500; }
.stat-divider { width: 1px; background: var(--border); }

/* ── RIGHT — Auth Card ── */
.auth-panel {
  background: #fff;
  border-left: 1px solid var(--border);
  display: flex; flex-direction: column;
  justify-content: center; padding: 48px 40px;
  position: relative; overflow: hidden;
}
.auth-panel::before {
  content: '';
  position: absolute; top: -60px; right: -60px;
  width: 200px; height: 200px; border-radius: 50%;
  background: linear-gradient(135deg, rgba(255,107,53,0.08), rgba(255,210,63,0.08));
  pointer-events: none;
}

.auth-toggle {
  display: flex; background: #f5f5f4;
  border-radius: 12px; padding: 4px;
  margin-bottom: 32px; gap: 4px;
}
.toggle-btn {
  flex: 1; padding: 10px; border: none; border-radius: 9px;
  font-family: 'Outfit', sans-serif; font-size: 14px; font-weight: 600;
  cursor: pointer; transition: all 0.25s; background: none; color: var(--muted);
}
.toggle-btn.active {
  background: #fff; color: var(--dark);
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.auth-title {
  font-family: 'Nunito', sans-serif;
  font-size: 24px; font-weight: 900; margin-bottom: 6px;
}
.auth-sub { font-size: 14px; color: var(--muted); margin-bottom: 28px; }

/* ── Form fields ── */
.field { margin-bottom: 16px; }
.field label {
  display: block; font-size: 12px; font-weight: 700;
  color: var(--dark); letter-spacing: 0.5px;
  text-transform: uppercase; margin-bottom: 6px;
}
.field input, .field select {
  width: 100%; padding: 12px 16px;
  border: 2px solid var(--border); border-radius: 12px;
  font-family: 'Outfit', sans-serif; font-size: 15px;
  outline: none; transition: border 0.2s, box-shadow 0.2s;
  background: #fafaf9; color: var(--dark);
}
.field input:focus, .field select:focus {
  border-color: var(--orange);
  box-shadow: 0 0 0 4px rgba(255,107,53,0.1);
  background: #fff;
}

.submit-btn {
  width: 100%; padding: 14px;
  background: linear-gradient(135deg, var(--orange) 0%, #ff8c42 100%);
  color: #fff; border: none; border-radius: 12px;
  font-family: 'Nunito', sans-serif; font-size: 16px; font-weight: 800;
  cursor: pointer; transition: all 0.2s; margin-top: 4px;
  box-shadow: 0 4px 15px rgba(255,107,53,0.35);
  letter-spacing: 0.3px;
}
.submit-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(255,107,53,0.45);
}
.submit-btn:active { transform: translateY(0); }

/* ── Alert messages ── */
.alert {
  border-radius: 10px; padding: 11px 14px;
  font-size: 13px; font-weight: 500; margin-bottom: 18px;
  display: flex; align-items: center; gap: 8px;
}
.alert-error   { background: #fff1f2; color: #be123c; border: 1.5px solid #fecdd3; }
.alert-success { background: #f0fdf4; color: #15803d; border: 1.5px solid #bbf7d0; }

/* ── Role cards ── */
.role-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin-bottom: 16px; }
.role-card {
  border: 2px solid var(--border); border-radius: 12px;
  padding: 12px 10px; text-align: center; cursor: pointer;
  transition: all 0.2s; background: #fafaf9;
}
.role-card:hover { border-color: var(--orange); background: rgba(255,107,53,0.04); }
.role-card.selected { border-color: var(--orange); background: rgba(255,107,53,0.07); }
.role-card input[type=radio] { display: none; }
.role-emoji { font-size: 22px; margin-bottom: 4px; }
.role-name { font-size: 13px; font-weight: 700; color: var(--dark); }

/* ── Divider ── */
.divider {
  display: flex; align-items: center; gap: 12px;
  margin: 20px 0; color: var(--muted); font-size: 12px;
}
.divider::before, .divider::after {
  content: ''; flex: 1; height: 1px; background: var(--border);
}

/* ── Animations ── */
@keyframes fadeUp {
  from { opacity: 0; transform: translateY(20px); }
  to   { opacity: 1; transform: translateY(0); }
}
.auth-panel { animation: fadeUp 0.4s ease both; }
.hero > * { animation: fadeUp 0.5s ease both; }
.hero > *:nth-child(1) { animation-delay: 0s; }
.hero > *:nth-child(2) { animation-delay: 0.05s; }
.hero > *:nth-child(3) { animation-delay: 0.1s; }
.hero > *:nth-child(4) { animation-delay: 0.15s; }
.hero > *:nth-child(5) { animation-delay: 0.2s; }

/* ── Form panels ── */
.form-panel { display: none; }
.form-panel.active { display: block; }

/* ── Responsive ── */
@media (max-width: 900px) {
  .page { grid-template-columns: 1fr; }
  .hero { padding: 40px 28px 0; }
  .auth-panel { border-left: none; border-top: 1px solid var(--border); padding: 36px 28px; }
  .stats-row { gap: 20px; }
}
</style>
</head>
<body>

<div class="bg-blobs">
  <div class="blob blob-1"></div>
  <div class="blob blob-2"></div>
  <div class="blob blob-3"></div>
  <div class="blob blob-4"></div>
</div>

<div class="page">

  <!-- ── LEFT HERO ── -->
  <div class="hero">
    <div class="logo">
      <div class="logo-icon">🎓</div>
      <div class="logo-text">Campus<span>Connect</span></div>
    </div>

    <div class="hero-tag">Now Live — Batch 2025</div>

    <h1>Your Dream Job<br/>Starts <span class="highlight">On Campus</span></h1>

    <p class="hero-desc">
      The all-in-one placement platform connecting students with top companies.
      Upload your resume, browse opportunities, and track every application — all in one place.
    </p>

    <div class="features">
      <div class="feature-pill">
        <div class="pill-icon" style="background:#fff3e0;">📄</div>
        Resume Upload
      </div>
      <div class="feature-pill">
        <div class="pill-icon" style="background:#e8f5e9;">💼</div>
        Job Postings
      </div>
      <div class="feature-pill">
        <div class="pill-icon" style="background:#ede7f6;">📊</div>
        Live Tracking
      </div>
      <div class="feature-pill">
        <div class="pill-icon" style="background:#e3f2fd;">🏢</div>
        Top Companies
      </div>
      <div class="feature-pill">
        <div class="pill-icon" style="background:#fce4ec;">🛡️</div>
        Admin Control
      </div>
    </div>

    <div class="stats-row">
      <div class="stat">
        <div class="stat-num">500+</div>
        <div class="stat-label">Students</div>
      </div>
      <div class="stat-divider"></div>
      <div class="stat">
        <div class="stat-num">80+</div>
        <div class="stat-label">Companies</div>
      </div>
      <div class="stat-divider"></div>
      <div class="stat">
        <div class="stat-num">95%</div>
        <div class="stat-label">Placement Rate</div>
      </div>
    </div>
  </div>

  <!-- ── RIGHT AUTH PANEL ── -->
  <div class="auth-panel">

    <!-- Toggle -->
    <div class="auth-toggle">
      <button class="toggle-btn active" onclick="switchForm('login', this)">Login</button>
      <button class="toggle-btn" onclick="switchForm('register', this)">Register</button>
    </div>

    <!-- ── LOGIN FORM ── -->
    <div class="form-panel active" id="form-login">
      <div class="auth-title">Welcome back! 👋</div>
      <div class="auth-sub">Login to access your dashboard</div>

      <%
        String loginError = (String) request.getAttribute("error");
        if (loginError != null) {
      %>
      <div class="alert alert-error">⚠️ <%= loginError %></div>
      <% } %>

      <form action="<%= request.getContextPath() %>/login" method="post">
        <div class="field">
          <label>Email Address</label>
          <input type="email" name="email" placeholder="you@email.com" required/>
        </div>
        <div class="field">
          <label>Password</label>
          <input type="password" name="password" placeholder="Your password" required/>
        </div>
        <button type="submit" class="submit-btn">Login →</button>
      </form>

      <div class="divider">or</div>
      <p style="text-align:center; font-size:13px; color:var(--muted);">
        New here?
        <a href="#" onclick="switchFormByName('register')"
           style="color:var(--orange); font-weight:700; text-decoration:none;">
          Create an account
        </a>
      </p>
    </div>

    <!-- ── REGISTER FORM ── -->
    <div class="form-panel" id="form-register">
      <div class="auth-title">Join CampusConnect 🚀</div>
      <div class="auth-sub">Create your free account today</div>

      <%
        String regError   = (String) request.getAttribute("error");
        String regSuccess = (String) request.getAttribute("success");
        if (regError != null) {
      %>
      <div class="alert alert-error">⚠️ <%= regError %></div>
      <% } %>
      <% if (regSuccess != null) { %>
      <div class="alert alert-success">✅ <%= regSuccess %></div>
      <% } %>

      <form action="<%= request.getContextPath() %>/register" method="post">
        <div class="field">
          <label>Full Name</label>
          <input type="text" name="name" placeholder="Your full name" required/>
        </div>
        <div class="field">
          <label>Email Address</label>
          <input type="email" name="email" placeholder="you@email.com" required/>
        </div>
        <div class="field">
          <label>Password</label>
          <input type="password" name="password" placeholder="Min 6 characters" required/>
        </div>

        <div class="field">
          <label>I am a...</label>
          <div class="role-grid">
            <label class="role-card" id="role-student" onclick="selectRole('student')">
              <input type="radio" name="role" value="student" required/>
              <div class="role-emoji">🎓</div>
              <div class="role-name">Student</div>
            </label>
            <label class="role-card" id="role-company" onclick="selectRole('company')">
              <input type="radio" name="role" value="company"/>
              <div class="role-emoji">🏢</div>
              <div class="role-name">Company / HR</div>
            </label>
          </div>
        </div>

        <button type="submit" class="submit-btn">Create Account 🎉</button>
      </form>

      <div class="divider">or</div>
      <p style="text-align:center; font-size:13px; color:var(--muted);">
        Already have an account?
        <a href="#" onclick="switchFormByName('login')"
           style="color:var(--orange); font-weight:700; text-decoration:none;">
          Login here
        </a>
      </p>
    </div>

  </div>
</div>

<script>
  function switchForm(name, btn) {
    document.querySelectorAll('.form-panel').forEach(p => p.classList.remove('active'));
    document.querySelectorAll('.toggle-btn').forEach(b => b.classList.remove('active'));
    document.getElementById('form-' + name).classList.add('active');
    btn.classList.add('active');
  }

  function switchFormByName(name) {
    document.querySelectorAll('.form-panel').forEach(p => p.classList.remove('active'));
    document.querySelectorAll('.toggle-btn').forEach(b => b.classList.remove('active'));
    document.getElementById('form-' + name).classList.add('active');
    document.querySelectorAll('.toggle-btn')[name === 'login' ? 0 : 1].classList.add('active');
  }

  function selectRole(role) {
    document.querySelectorAll('.role-card').forEach(c => c.classList.remove('selected'));
    document.getElementById('role-' + role).classList.add('selected');
    document.querySelector(`input[value="${role}"]`).checked = true;
  }

  // Auto-show register tab if there's a register error/success
  <% if (request.getAttribute("error") != null || request.getAttribute("success") != null) { %>
    switchFormByName('register');
  <% } %>
</script>
</body>
</html>
