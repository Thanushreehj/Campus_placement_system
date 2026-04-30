<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>Admin Dashboard — CampusConnect</title>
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
  --red:    #ef4444;
  --bg:     #f8f7ff;
  --dark:   #1a0a2e;
  --card:   #ffffff;
  --muted:  #6b7280;
  --border: #e5e7eb;
  --sidebar-w: 240px;
}

* { box-sizing: border-box; margin: 0; padding: 0; }

body {
  font-family: 'Outfit', sans-serif;
  background: var(--bg);
  color: var(--dark);
  min-height: 100vh;
  display: flex;
}

/* ══ SIDEBAR ══ */
.sidebar {
  width: var(--sidebar-w);
  background: var(--dark);
  min-height: 100vh;
  position: fixed; top: 0; left: 0;
  display: flex; flex-direction: column;
  z-index: 100; padding: 0 0 24px;
  overflow: hidden;
}
.sidebar::before {
  content: '';
  position: absolute; top: -80px; right: -80px;
  width: 200px; height: 200px; border-radius: 50%;
  background: radial-gradient(circle, rgba(255,107,53,0.2), transparent 70%);
  pointer-events: none;
}
.sidebar-logo {
  padding: 24px 20px 20px;
  border-bottom: 1px solid rgba(255,255,255,0.07);
  margin-bottom: 8px;
}
.sidebar-logo-inner { display: flex; align-items: center; gap: 10px; }
.logo-icon {
  width: 36px; height: 36px; border-radius: 10px;
  background: linear-gradient(135deg, var(--orange), var(--yellow));
  display: flex; align-items: center; justify-content: center;
  font-size: 18px;
}
.logo-text { font-family: 'Nunito', sans-serif; font-size: 17px; font-weight: 900; color: #fff; }
.logo-text span { color: var(--orange); }

.sidebar-user {
  padding: 16px 20px;
  margin: 0 12px 16px;
  background: rgba(255,255,255,0.05);
  border-radius: 12px;
  border: 1px solid rgba(255,255,255,0.08);
}
.sidebar-avatar {
  width: 40px; height: 40px; border-radius: 50%;
  background: linear-gradient(135deg, var(--orange), var(--pink));
  display: flex; align-items: center; justify-content: center;
  font-size: 18px; margin-bottom: 8px;
}
.sidebar-name { font-size: 14px; font-weight: 700; color: #fff; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.sidebar-role { font-size: 11px; color: rgba(255,255,255,0.4); text-transform: uppercase; letter-spacing: 1px; margin-top: 2px; }

.nav-section-label {
  font-size: 10px; font-weight: 700; color: rgba(255,255,255,0.25);
  text-transform: uppercase; letter-spacing: 1.5px;
  padding: 0 20px; margin-bottom: 6px;
}
.nav-item {
  display: flex; align-items: center; gap: 12px;
  padding: 11px 20px; cursor: pointer;
  color: rgba(255,255,255,0.55); font-size: 14px; font-weight: 600;
  border: none; background: none; width: 100%; text-align: left;
  margin-bottom: 2px; position: relative; transition: all 0.2s;
}
.nav-item:hover { color: #fff; background: rgba(255,255,255,0.06); }
.nav-item.active { color: #fff; background: rgba(255,107,53,0.15); }
.nav-item.active::before {
  content: '';
  position: absolute; left: 0; top: 0; bottom: 0;
  width: 3px; background: var(--orange); border-radius: 0 2px 2px 0;
}
.nav-icon { font-size: 18px; width: 22px; text-align: center; }
.nav-badge {
  margin-left: auto; background: var(--red);
  color: #fff; font-size: 10px; font-weight: 800;
  padding: 2px 7px; border-radius: 20px; min-width: 20px; text-align: center;
}

.sidebar-bottom { margin-top: auto; padding: 0 12px; }
.logout-btn {
  display: flex; align-items: center; gap: 10px;
  padding: 11px 16px; border-radius: 10px;
  color: rgba(255,255,255,0.4); font-size: 14px; font-weight: 600;
  text-decoration: none; transition: all 0.2s; width: 100%;
  border: 1px solid rgba(255,255,255,0.08); background: none; cursor: pointer;
}
.logout-btn:hover { color: var(--red); border-color: rgba(239,68,68,0.3); background: rgba(239,68,68,0.07); }

/* ══ MAIN ══ */
.main { margin-left: var(--sidebar-w); flex: 1; min-height: 100vh; display: flex; flex-direction: column; }

.topbar {
  background: #fff; border-bottom: 1px solid var(--border);
  padding: 16px 32px; display: flex;
  align-items: center; justify-content: space-between;
  position: sticky; top: 0; z-index: 50;
}
.topbar-title { font-family: 'Nunito', sans-serif; font-size: 20px; font-weight: 900; color: var(--dark); }
.topbar-title span { color: var(--orange); }
.admin-pill {
  display: flex; align-items: center; gap: 7px;
  font-size: 13px; font-weight: 600;
  padding: 7px 14px; border-radius: 20px;
  background: linear-gradient(135deg, rgba(255,107,53,0.1), rgba(124,58,237,0.1));
  color: var(--dark); border: 1px solid rgba(255,107,53,0.2);
}

.content { padding: 28px 32px; flex: 1; }
.panel { display: none; }
.panel.active { display: block; animation: fadeUp 0.3s ease; }
@keyframes fadeUp {
  from { opacity: 0; transform: translateY(14px); }
  to   { opacity: 1; transform: translateY(0); }
}

/* ══ BANNER ══ */
.welcome-banner {
  background: linear-gradient(135deg, #2d0a4e 0%, #1a0a2e 60%, #3d1a00 100%);
  border-radius: 20px; padding: 28px 32px;
  margin-bottom: 24px; position: relative; overflow: hidden;
  display: flex; align-items: center; justify-content: space-between;
}
.welcome-banner::before {
  content: '';
  position: absolute; top: -60px; right: -60px;
  width: 220px; height: 220px; border-radius: 50%;
  background: radial-gradient(circle, rgba(255,107,53,0.25), transparent 70%);
}
.welcome-banner::after {
  content: '';
  position: absolute; bottom: -40px; left: 30%;
  width: 180px; height: 180px; border-radius: 50%;
  background: radial-gradient(circle, rgba(124,58,237,0.2), transparent 70%);
}
.welcome-text { position: relative; z-index: 1; }
.welcome-greeting { font-size: 13px; color: rgba(255,255,255,0.5); text-transform: uppercase; letter-spacing: 1.5px; margin-bottom: 6px; }
.welcome-name { font-family: 'Nunito', sans-serif; font-size: 28px; font-weight: 900; color: #fff; margin-bottom: 8px; }
.welcome-name span { color: var(--yellow); }
.welcome-sub { font-size: 14px; color: rgba(255,255,255,0.5); }
.welcome-emoji { font-size: 64px; position: relative; z-index: 1; }

/* ══ STATS ══ */
.stats-grid { display: grid; grid-template-columns: repeat(5, 1fr); gap: 14px; margin-bottom: 24px; }
.stat-card {
  background: #fff; border-radius: 16px; padding: 18px 16px;
  border: 1px solid var(--border);
  display: flex; flex-direction: column; align-items: center;
  transition: transform 0.2s, box-shadow 0.2s; text-align: center;
}
.stat-card:hover { transform: translateY(-3px); box-shadow: 0 8px 24px rgba(0,0,0,0.08); }
.stat-icon { font-size: 24px; margin-bottom: 10px; }
.stat-num { font-family: 'Nunito', sans-serif; font-size: 28px; font-weight: 900; line-height: 1; }
.stat-label { font-size: 11px; color: var(--muted); margin-top: 4px; font-weight: 500; }

/* ══ TWO COL ══ */
.two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }

/* ══ CARD ══ */
.card { background: #fff; border-radius: 16px; padding: 22px; border: 1px solid var(--border); margin-bottom: 20px; }
.card-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 18px; }
.card-title { font-family: 'Nunito', sans-serif; font-size: 16px; font-weight: 800; color: var(--dark); display: flex; align-items: center; gap: 8px; }

/* ══ QUICK ACTIONS ══ */
.action-grid { display: grid; grid-template-columns: repeat(3,1fr); gap: 12px; }
.action-btn {
  display: flex; flex-direction: column; align-items: center; gap: 8px;
  padding: 18px 12px; border-radius: 14px; border: 1.5px solid var(--border);
  background: var(--bg); cursor: pointer; transition: all 0.2s;
  font-family: 'Outfit', sans-serif; font-size: 13px; font-weight: 700; color: var(--dark);
}
.action-btn:hover { border-color: var(--orange); background: rgba(255,107,53,0.04); transform: translateY(-2px); }
.action-btn-icon { font-size: 28px; }

/* ══ PENDING ALERT ══ */
.pending-alert {
  background: #fff7ed; border: 1.5px solid rgba(255,107,53,0.3);
  border-radius: 14px; padding: 14px 20px;
  color: #92400e; font-size: 13px; font-weight: 600;
  margin-bottom: 20px; display: flex; align-items: center; justify-content: space-between; gap: 12px;
}
.pending-alert-left { display: flex; align-items: center; gap: 10px; }

/* ══ FILTER BAR ══ */
.filter-bar { display: flex; align-items: center; gap: 12px; margin-bottom: 18px; flex-wrap: wrap; }
.search-wrap { position: relative; }
.search-wrap input {
  padding: 10px 16px 10px 40px;
  border: 2px solid var(--border); border-radius: 10px;
  font-family: 'Outfit', sans-serif; font-size: 14px;
  outline: none; width: 240px; transition: all 0.2s; background: #fff;
}
.search-wrap input:focus { border-color: var(--orange); width: 280px; }
.search-wrap::before { content: '🔍'; position: absolute; left: 12px; top: 50%; transform: translateY(-50%); font-size: 14px; }
.filter-select {
  padding: 10px 14px; border: 2px solid var(--border);
  border-radius: 10px; font-family: 'Outfit', sans-serif;
  font-size: 13px; font-weight: 600; outline: none;
  background: #fff; color: var(--dark); cursor: pointer; transition: border-color 0.2s;
}
.filter-select:focus { border-color: var(--orange); }
.results-count { font-size: 13px; color: var(--muted); margin-left: auto; font-weight: 500; }

/* ══ TABLE ══ */
.table-wrap { overflow-x: auto; }
table { width: 100%; border-collapse: collapse; font-size: 13px; min-width: 600px; }
th {
  text-align: left; padding: 10px 14px;
  font-size: 11px; font-weight: 700; color: var(--muted);
  text-transform: uppercase; letter-spacing: 1px;
  background: var(--bg); border-bottom: 2px solid var(--border);
}
td { padding: 13px 14px; border-bottom: 1px solid var(--border); vertical-align: middle; }
tr:last-child td { border-bottom: none; }
tr:hover td { background: #fafaf9; }

/* ══ BADGES ══ */
.badge { display: inline-flex; align-items: center; gap: 4px; font-size: 11px; font-weight: 700; padding: 4px 10px; border-radius: 20px; text-transform: uppercase; letter-spacing: 0.5px; }
.badge-approved { background: #f0fdf4; color: var(--green); }
.badge-pending  { background: #fff7ed; color: var(--orange); }
.badge-active   { background: #eff6ff; color: var(--blue); }
.badge-closed   { background: #fef2f2; color: var(--red); }

/* ══ AVATAR INITIALS ══ */
.avatar-circle {
  width: 34px; height: 34px; border-radius: 10px;
  display: flex; align-items: center; justify-content: center;
  font-size: 13px; color: #fff; font-weight: 800; flex-shrink: 0;
}
.student-row { display: flex; align-items: center; gap: 10px; }
.student-detail .name { font-weight: 700; color: var(--dark); font-size: 14px; }
.student-detail .email { font-size: 12px; color: var(--muted); margin-top: 1px; }
.cgpa-chip { display: inline-flex; align-items: center; gap: 3px; background: #f0fdf4; color: var(--green); font-size: 12px; font-weight: 700; padding: 3px 9px; border-radius: 20px; }

/* ══ BUTTONS ══ */
.btn {
  display: inline-flex; align-items: center; gap: 5px;
  padding: 6px 13px; border: none; border-radius: 8px;
  font-family: 'Outfit', sans-serif; font-size: 12px; font-weight: 700;
  cursor: pointer; transition: all 0.2s;
}
.btn-approve { background: linear-gradient(135deg, var(--green), #059669); color: #fff; box-shadow: 0 2px 8px rgba(16,185,129,0.3); }
.btn-approve:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(16,185,129,0.4); }
.btn-revoke  { background: linear-gradient(135deg, #d97706, #b45309); color: #fff; }
.btn-revoke:hover { transform: translateY(-1px); }
.btn-remove  { background: #fef2f2; color: var(--red); border: 1px solid rgba(239,68,68,0.2); }
.btn-remove:hover { background: #fee2e2; }
.btn-ghost   { background: var(--bg); color: var(--dark); border: 1.5px solid var(--border); }
.btn-ghost:hover { border-color: var(--orange); color: var(--orange); }
.btn-actions { display: flex; align-items: center; gap: 6px; flex-wrap: nowrap; }

/* ══ EMPTY STATE ══ */
.empty-state { text-align: center; padding: 48px 20px; color: var(--muted); }
.empty-icon  { font-size: 48px; margin-bottom: 12px; }
.empty-title { font-family: 'Nunito', sans-serif; font-size: 17px; font-weight: 800; color: var(--dark); margin-bottom: 4px; }
</style>
</head>
<body>

<%
  Map<String, Integer> stats      = (Map<String, Integer>) request.getAttribute("stats");
  List<Map<String, Object>> students   = (List<Map<String, Object>>) request.getAttribute("students");
  List<Map<String, Object>> companies  = (List<Map<String, Object>>) request.getAttribute("companies");
  List<Map<String, Object>> jobs       = (List<Map<String, Object>>) request.getAttribute("jobs");
  String userName = (String) session.getAttribute("userName");
  int pendingCount = stats.getOrDefault("pendingCompanies", 0);
%>

<!-- ══ SIDEBAR ══ -->
<aside class="sidebar">
  <div class="sidebar-logo">
    <div class="sidebar-logo-inner">
      <div class="logo-icon">🎓</div>
      <div class="logo-text">Campus<span>Connect</span></div>
    </div>
  </div>

  <div class="sidebar-user">
    <div class="sidebar-avatar">🛡️</div>
    <div class="sidebar-name"><%= userName %></div>
    <div class="sidebar-role">Administrator</div>
  </div>

  <div class="nav-section-label" style="margin-top:8px;">Menu</div>

  <button class="nav-item active" onclick="showPanel('overview', this)">
    <span class="nav-icon">📊</span> Overview
  </button>
  <button class="nav-item" onclick="showPanel('companies', this)">
    <span class="nav-icon">🏢</span> Companies
    <% if (pendingCount > 0) { %>
      <span class="nav-badge"><%= pendingCount %></span>
    <% } %>
  </button>
  <button class="nav-item" onclick="showPanel('students', this)">
    <span class="nav-icon">🎓</span> Students
  </button>
  <button class="nav-item" onclick="showPanel('jobs', this)">
    <span class="nav-icon">💼</span> Jobs
  </button>

  <div class="sidebar-bottom">
    <a href="<%= request.getContextPath() %>/logout" class="logout-btn">
      <span>🚪</span> Logout
    </a>
  </div>
</aside>

<!-- ══ MAIN ══ -->
<div class="main">

  <div class="topbar">
    <div class="topbar-title" id="topbar-title">
      📊 Admin <span>Panel</span>
    </div>
    <div class="admin-pill">🛡️ Super Admin</div>
  </div>

  <div class="content">

    <!-- Pending approval alert -->
    <% if (pendingCount > 0) { %>
    <div class="pending-alert">
      <div class="pending-alert-left">
        ⚠️ <span><strong><%= pendingCount %> company <%= pendingCount == 1 ? "registration" : "registrations" %></strong> awaiting your approval.</span>
      </div>
      <button class="btn btn-approve" onclick="showPanel('companies', null)">Review Now →</button>
    </div>
    <% } %>

    <!-- ══════════ OVERVIEW ══════════ -->
    <div class="panel active" id="panel-overview">

      <div class="welcome-banner">
        <div class="welcome-text">
          <div class="welcome-greeting">Admin Dashboard</div>
          <div class="welcome-name">Welcome back, <span><%= userName.split(" ")[0] %>!</span></div>
          <div class="welcome-sub">Here's a full snapshot of the platform today.</div>
        </div>
        <div class="welcome-emoji">🛡️</div>
      </div>

      <div class="stats-grid">
        <div class="stat-card">
          <div class="stat-icon">🎓</div>
          <div class="stat-num" style="color:var(--blue);"><%= stats.getOrDefault("totalStudents", 0) %></div>
          <div class="stat-label">Students</div>
        </div>
        <div class="stat-card">
          <div class="stat-icon">🏢</div>
          <div class="stat-num" style="color:var(--teal);"><%= stats.getOrDefault("totalCompanies", 0) %></div>
          <div class="stat-label">Companies</div>
        </div>
        <div class="stat-card">
          <div class="stat-icon">⏳</div>
          <div class="stat-num" style="color:var(--orange);"><%= pendingCount %></div>
          <div class="stat-label">Pending Approval</div>
        </div>
        <div class="stat-card">
          <div class="stat-icon">💼</div>
          <div class="stat-num" style="color:var(--purple);"><%= stats.getOrDefault("totalJobs", 0) %></div>
          <div class="stat-label">Job Postings</div>
        </div>
        <div class="stat-card">
          <div class="stat-icon">📨</div>
          <div class="stat-num" style="color:var(--green);"><%= stats.getOrDefault("totalApps", 0) %></div>
          <div class="stat-label">Applications</div>
        </div>
      </div>

      <div class="two-col">

        <!-- Quick Actions -->
        <div class="card">
          <div class="card-header">
            <div class="card-title">⚡ Quick Actions</div>
          </div>
          <div class="action-grid">
            <button class="action-btn" onclick="showPanel('companies', null)">
              <div class="action-btn-icon">🏢</div>
              <span>Manage Companies</span>
            </button>
            <button class="action-btn" onclick="showPanel('students', null)">
              <div class="action-btn-icon">🎓</div>
              <span>Manage Students</span>
            </button>
            <button class="action-btn" onclick="showPanel('jobs', null)">
              <div class="action-btn-icon">💼</div>
              <span>View All Jobs</span>
            </button>
          </div>
        </div>

        <!-- Platform snapshot -->
        <div class="card">
          <div class="card-header">
            <div class="card-title">📈 Platform Snapshot</div>
          </div>
          <div style="display:flex; flex-direction:column; gap:10px;">
            <%
              int totalStudents  = stats.getOrDefault("totalStudents", 0);
              int totalCompanies = stats.getOrDefault("totalCompanies", 0);
              int totalJobs      = stats.getOrDefault("totalJobs", 0);
              int totalApps      = stats.getOrDefault("totalApps", 0);
              int approvedCos    = totalCompanies - pendingCount;
              double approvalRate = totalCompanies > 0 ? (approvedCos * 100.0 / totalCompanies) : 0;
              double appsPerJob   = totalJobs > 0 ? (totalApps * 1.0 / totalJobs) : 0;
            %>
            <div style="background:var(--bg); border-radius:10px; padding:12px 16px; display:flex; justify-content:space-between; align-items:center;">
              <span style="font-size:13px; color:var(--muted); font-weight:600;">Company Approval Rate</span>
              <span style="font-family:'Nunito',sans-serif; font-size:18px; font-weight:900; color:var(--green);"><%= String.format("%.0f", approvalRate) %>%</span>
            </div>
            <div style="background:var(--bg); border-radius:10px; padding:12px 16px; display:flex; justify-content:space-between; align-items:center;">
              <span style="font-size:13px; color:var(--muted); font-weight:600;">Avg. Applications / Job</span>
              <span style="font-family:'Nunito',sans-serif; font-size:18px; font-weight:900; color:var(--blue);"><%= String.format("%.1f", appsPerJob) %></span>
            </div>
            <div style="background:var(--bg); border-radius:10px; padding:12px 16px; display:flex; justify-content:space-between; align-items:center;">
              <span style="font-size:13px; color:var(--muted); font-weight:600;">Approved Companies</span>
              <span style="font-family:'Nunito',sans-serif; font-size:18px; font-weight:900; color:var(--teal);"><%= approvedCos %> / <%= totalCompanies %></span>
            </div>
          </div>
        </div>
      </div>

      <!-- Recent Companies Pending -->
      <% long pendingList = companies.stream().filter(c -> !(Boolean)c.get("approved")).count();
         if (pendingList > 0) { %>
      <div class="card">
        <div class="card-header">
          <div class="card-title">⏳ Pending Company Approvals</div>
          <button class="btn btn-ghost" style="padding:6px 14px; font-size:12px;" onclick="showPanel('companies', null)">View All →</button>
        </div>
        <% int shown = 0;
           for (Map<String, Object> c : companies) {
             if ((Boolean) c.get("approved")) continue;
             if (shown++ >= 3) break;
             String initial = c.get("companyName").toString().substring(0,1).toUpperCase();
        %>
        <div style="display:flex; align-items:center; gap:14px; padding:12px 0; border-bottom:1px solid var(--border);">
          <div class="avatar-circle" style="background:linear-gradient(135deg,var(--teal),var(--blue));"><%= initial %></div>
          <div style="flex:1;">
            <div style="font-size:14px; font-weight:700; color:var(--dark);"><%= c.get("companyName") %></div>
            <div style="font-size:12px; color:var(--muted);"><%= c.getOrDefault("industry","—") %> · <%= c.get("email") %></div>
          </div>
          <form action="<%= request.getContextPath() %>/admin/approve-company" method="post">
            <input type="hidden" name="companyId" value="<%= c.get("companyId") %>"/>
            <input type="hidden" name="approve" value="true"/>
            <button type="submit" class="btn btn-approve">✔ Approve</button>
          </form>
        </div>
        <% } %>
      </div>
      <% } %>

    </div><!-- /overview -->

    <!-- ══════════ COMPANIES ══════════ -->
    <div class="panel" id="panel-companies">

      <div style="font-family:'Nunito',sans-serif; font-size:22px; font-weight:900; margin-bottom:20px;">
        All Companies
        <span style="font-size:14px; font-weight:600; color:var(--muted); margin-left:10px;"><%= companies.size() %> registered</span>
        <% if (pendingCount > 0) { %>
          <span class="badge badge-pending" style="margin-left:8px; font-size:12px;"><%= pendingCount %> pending</span>
        <% } %>
      </div>

      <div class="filter-bar">
        <div class="search-wrap">
          <input type="text" id="compSearch" placeholder="Search companies..." onkeyup="filterTable('companiesTable', this.value, 'compCount')"/>
        </div>
        <select class="filter-select" id="compStatusFilter" onchange="filterByStatus('companiesTable', this.value, 'compCount')">
          <option value="">All Statuses</option>
          <option value="approved">Approved</option>
          <option value="pending">Pending</option>
        </select>
        <span class="results-count" id="compCount"><%= companies.size() %> companies</span>
      </div>

      <div class="card" style="padding:0; overflow:hidden;">
        <div class="table-wrap">
        <table id="companiesTable">
          <thead>
            <tr>
              <th>Company</th>
              <th>Industry</th>
              <th>Registered On</th>
              <th>Status</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
          <% for (Map<String, Object> c : companies) {
            boolean approved = (Boolean) c.get("approved");
            String initial = c.get("companyName").toString().substring(0,1).toUpperCase();
          %>
          <tr data-status="<%= approved ? "approved" : "pending" %>">
            <td>
              <div class="student-row">
                <div class="avatar-circle" style="background:linear-gradient(135deg,var(--teal),var(--blue));"><%= initial %></div>
                <div class="student-detail">
                  <div class="name"><%= c.get("companyName") %></div>
                  <div class="email"><%= c.get("email") %></div>
                </div>
              </div>
            </td>
            <td style="color:var(--muted);"><%= c.getOrDefault("industry","—") %></td>
            <td style="font-size:12px; color:var(--muted);"><%= c.get("createdAt") %></td>
            <td>
              <% if (approved) { %>
                <span class="badge badge-approved">✅ Approved</span>
              <% } else { %>
                <span class="badge badge-pending">⏳ Pending</span>
              <% } %>
            </td>
            <td>
              <div class="btn-actions">
                <% if (!approved) { %>
                  <form action="<%= request.getContextPath() %>/admin/approve-company" method="post">
                    <input type="hidden" name="companyId" value="<%= c.get("companyId") %>"/>
                    <input type="hidden" name="approve" value="true"/>
                    <button type="submit" class="btn btn-approve">✔ Approve</button>
                  </form>
                <% } else { %>
                  <form action="<%= request.getContextPath() %>/admin/approve-company" method="post">
                    <input type="hidden" name="companyId" value="<%= c.get("companyId") %>"/>
                    <input type="hidden" name="approve" value="false"/>
                    <button type="submit" class="btn btn-revoke">✖ Revoke</button>
                  </form>
                <% } %>
                <form action="<%= request.getContextPath() %>/admin/remove-user" method="post"
                      onsubmit="return confirm('Delete this company account? This cannot be undone.')">
                  <input type="hidden" name="userId" value="<%= c.get("userId") %>"/>
                  <button type="submit" class="btn btn-remove">🗑 Remove</button>
                </form>
              </div>
            </td>
          </tr>
          <% } %>
          </tbody>
        </table>
        </div>
      </div>

    </div><!-- /companies -->

    <!-- ══════════ STUDENTS ══════════ -->
    <div class="panel" id="panel-students">

      <div style="font-family:'Nunito',sans-serif; font-size:22px; font-weight:900; margin-bottom:20px;">
        All Students
        <span style="font-size:14px; font-weight:600; color:var(--muted); margin-left:10px;"><%= students.size() %> registered</span>
      </div>

      <div class="filter-bar">
        <div class="search-wrap">
          <input type="text" id="stuSearch" placeholder="Search students..." onkeyup="filterTable('studentsTable', this.value, 'stuCount')"/>
        </div>
        <span class="results-count" id="stuCount"><%= students.size() %> students</span>
      </div>

      <div class="card" style="padding:0; overflow:hidden;">
        <div class="table-wrap">
        <table id="studentsTable">
          <thead>
            <tr>
              <th>Student</th>
              <th>Branch</th>
              <th>CGPA</th>
              <th>Grad Year</th>
              <th>Resume</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
          <% for (Map<String, Object> s : students) {
            String initial = s.get("name").toString().substring(0,1).toUpperCase();
          %>
          <tr>
            <td>
              <div class="student-row">
                <div class="avatar-circle" style="background:linear-gradient(135deg,var(--purple),var(--pink));"><%= initial %></div>
                <div class="student-detail">
                  <div class="name"><%= s.get("name") %></div>
                  <div class="email"><%= s.get("email") %></div>
                </div>
              </div>
            </td>
            <td style="color:var(--muted);"><%= s.getOrDefault("branch","—") %></td>
            <td><span class="cgpa-chip">🎓 <%= s.get("cgpa") %></span></td>
            <td style="color:var(--muted); font-size:13px;"><%= s.get("graduationYear") %></td>
            <td>
              <% if (s.get("resumePath") != null) { %>
                <a href="<%= request.getContextPath() %>/<%= s.get("resumePath") %>"
                   target="_blank" class="btn btn-ghost" style="font-size:12px; padding:5px 12px;">📄 View</a>
              <% } else { %>
                <span style="color:var(--muted); font-size:12px;">None</span>
              <% } %>
            </td>
            <td>
              <form action="<%= request.getContextPath() %>/admin/remove-user" method="post"
                    onsubmit="return confirm('Delete this student account? This cannot be undone.')">
                <input type="hidden" name="userId" value="<%= s.get("userId") %>"/>
                <button type="submit" class="btn btn-remove">🗑 Remove</button>
              </form>
            </td>
          </tr>
          <% } %>
          </tbody>
        </table>
        </div>
      </div>

    </div><!-- /students -->

    <!-- ══════════ JOBS ══════════ -->
    <div class="panel" id="panel-jobs">

      <div style="font-family:'Nunito',sans-serif; font-size:22px; font-weight:900; margin-bottom:20px;">
        All Job Postings
        <span style="font-size:14px; font-weight:600; color:var(--muted); margin-left:10px;"><%= jobs.size() %> total</span>
      </div>

      <div class="filter-bar">
        <div class="search-wrap">
          <input type="text" id="jobSearch" placeholder="Search jobs or companies..." onkeyup="filterTable('jobsTable', this.value, 'jobCount')"/>
        </div>
        <select class="filter-select" id="jobStatusFilter" onchange="filterByStatus('jobsTable', this.value, 'jobCount')">
          <option value="">All Statuses</option>
          <option value="active">Active</option>
          <option value="closed">Closed</option>
        </select>
        <span class="results-count" id="jobCount"><%= jobs.size() %> jobs</span>
      </div>

      <div class="card" style="padding:0; overflow:hidden;">
        <div class="table-wrap">
        <table id="jobsTable">
          <thead>
            <tr>
              <th>Job Title</th>
              <th>Company</th>
              <th>Location</th>
              <th>Package</th>
              <th>Deadline</th>
              <th>Status</th>
              <th>Posted On</th>
            </tr>
          </thead>
          <tbody>
          <% for (Map<String, Object> j : jobs) {
            boolean isActive = (Boolean) j.get("isActive");
            String jInitial = j.get("companyName").toString().substring(0,1).toUpperCase();
          %>
          <tr data-status="<%= isActive ? "active" : "closed" %>">
            <td style="font-weight:700; color:var(--dark);"><%= j.get("title") %></td>
            <td>
              <div style="display:flex; align-items:center; gap:8px;">
                <div class="avatar-circle" style="width:28px; height:28px; font-size:11px; background:linear-gradient(135deg,var(--teal),var(--blue));"><%= jInitial %></div>
                <span style="font-size:13px; font-weight:600;"><%= j.get("companyName") %></span>
              </div>
            </td>
            <td style="color:var(--muted); font-size:13px;"><%= j.getOrDefault("location","—") %></td>
            <td style="font-weight:700; color:var(--green); font-size:13px;">
              <% if ((double)j.get("packageLpa") > 0) { %><%= j.get("packageLpa") %> LPA<% } else { %>—<% } %>
            </td>
            <td style="font-size:12px; color:var(--muted);"><%= j.get("deadline") %></td>
            <td>
              <% if (isActive) { %>
                <span class="badge badge-active">● Active</span>
              <% } else { %>
                <span class="badge badge-closed">● Closed</span>
              <% } %>
            </td>
            <td style="font-size:12px; color:var(--muted);"><%= j.get("postedAt") %></td>
          </tr>
          <% } %>
          </tbody>
        </table>
        </div>
      </div>

    </div><!-- /jobs -->

  </div><!-- /content -->
</div><!-- /main -->

<script>
  const topbarTitles = {
    overview:  '📊 Admin <span style="color:var(--orange)">Panel</span>',
    companies: '🏢 Manage <span style="color:var(--orange)">Companies</span>',
    students:  '🎓 Manage <span style="color:var(--orange)">Students</span>',
    jobs:      '💼 All <span style="color:var(--orange)">Jobs</span>'
  };

  function showPanel(id, btn) {
    document.querySelectorAll('.panel').forEach(p => p.classList.remove('active'));
    document.querySelectorAll('.nav-item').forEach(b => b.classList.remove('active'));
    document.getElementById('panel-' + id).classList.add('active');
    document.getElementById('topbar-title').innerHTML = topbarTitles[id] || '';
    if (btn) {
      btn.classList.add('active');
    } else {
      document.querySelectorAll('.nav-item').forEach(b => {
        if (b.getAttribute('onclick') && b.getAttribute('onclick').includes("'" + id + "'")) {
          b.classList.add('active');
        }
      });
    }
  }

  function countVisible(tableId) {
    return document.querySelectorAll('#' + tableId + ' tbody tr:not([style*="none"])').length;
  }

  function filterTable(tableId, query, countId) {
    const q = query.toLowerCase();
    const statusFilter = tableId === 'companiesTable'
      ? document.getElementById('compStatusFilter').value
      : tableId === 'jobsTable'
        ? document.getElementById('jobStatusFilter').value
        : '';
    document.querySelectorAll('#' + tableId + ' tbody tr').forEach(row => {
      const textMatch   = row.innerText.toLowerCase().includes(q);
      const statusMatch = !statusFilter || row.dataset.status === statusFilter;
      row.style.display = (textMatch && statusMatch) ? '' : 'none';
    });
    if (countId) document.getElementById(countId).textContent = countVisible(tableId) + ' shown';
  }

  function filterByStatus(tableId, status, countId) {
    const searchInput = tableId === 'companiesTable'
      ? document.getElementById('compSearch')
      : document.getElementById('jobSearch');
    const q = searchInput ? searchInput.value.toLowerCase() : '';
    document.querySelectorAll('#' + tableId + ' tbody tr').forEach(row => {
      const textMatch   = !q || row.innerText.toLowerCase().includes(q);
      const statusMatch = !status || row.dataset.status === status;
      row.style.display = (textMatch && statusMatch) ? '' : 'none';
    });
    if (countId) document.getElementById(countId).textContent = countVisible(tableId) + ' shown';
  }
</script>
</body>
</html>
