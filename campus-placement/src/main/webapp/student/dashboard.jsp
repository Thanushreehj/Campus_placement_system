<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>My Dashboard — CampusConnect</title>
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
<style>
:root {
  --orange: #ff6b35; --yellow: #ffd23f; --purple: #7c3aed;
  --teal: #0d9488; --pink: #ec4899; --blue: #3b82f6;
  --green: #10b981; --red: #ef4444; --amber: #f59e0b;
  --bg: #f8f7ff; --dark: #1a0a2e; --muted: #6b7280;
  --border: #e5e7eb; --sidebar-w: 240px;
}
* { box-sizing: border-box; margin: 0; padding: 0; }
body { font-family: 'Outfit', sans-serif; background: var(--bg); color: var(--dark); min-height: 100vh; display: flex; }

/* ── Sidebar ── */
.sidebar { width: var(--sidebar-w); background: var(--dark); min-height: 100vh; position: fixed; top: 0; left: 0; display: flex; flex-direction: column; z-index: 100; padding-bottom: 24px; overflow: hidden; }
.sidebar::before { content: ''; position: absolute; top: -80px; right: -80px; width: 200px; height: 200px; border-radius: 50%; background: radial-gradient(circle, rgba(255,107,53,0.2), transparent 70%); pointer-events: none; }
.sidebar-logo { padding: 24px 20px 20px; border-bottom: 1px solid rgba(255,255,255,0.07); margin-bottom: 8px; }
.sidebar-logo-inner { display: flex; align-items: center; gap: 10px; }
.logo-icon { width: 36px; height: 36px; border-radius: 10px; background: linear-gradient(135deg, var(--orange), var(--yellow)); display: flex; align-items: center; justify-content: center; font-size: 18px; }
.logo-text { font-family: 'Nunito', sans-serif; font-size: 17px; font-weight: 900; color: #fff; }
.logo-text span { color: var(--orange); }
.sidebar-user { padding: 16px 20px; margin: 0 12px 16px; background: rgba(255,255,255,0.05); border-radius: 12px; border: 1px solid rgba(255,255,255,0.08); }
.sidebar-avatar { width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg, var(--purple), var(--pink)); display: flex; align-items: center; justify-content: center; font-size: 18px; margin-bottom: 8px; }
.sidebar-name { font-size: 14px; font-weight: 700; color: #fff; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.sidebar-role { font-size: 11px; color: rgba(255,255,255,0.4); text-transform: uppercase; letter-spacing: 1px; margin-top: 2px; }
.nav-section-label { font-size: 10px; font-weight: 700; color: rgba(255,255,255,0.25); text-transform: uppercase; letter-spacing: 1.5px; padding: 0 20px; margin-bottom: 6px; }
.nav-item { display: flex; align-items: center; gap: 12px; padding: 11px 20px; cursor: pointer; color: rgba(255,255,255,0.55); font-size: 14px; font-weight: 600; transition: all 0.2s; border: none; background: none; width: 100%; text-align: left; margin-bottom: 2px; position: relative; }
.nav-item:hover { color: #fff; background: rgba(255,255,255,0.06); }
.nav-item.active { color: #fff; background: rgba(255,107,53,0.15); }
.nav-item.active::before { content: ''; position: absolute; left: 0; top: 0; bottom: 0; width: 3px; background: var(--orange); border-radius: 0 2px 2px 0; }
.nav-icon { font-size: 18px; width: 22px; text-align: center; }
.sidebar-bottom { margin-top: auto; padding: 0 12px; }
.logout-btn { display: flex; align-items: center; gap: 10px; padding: 11px 16px; border-radius: 10px; color: rgba(255,255,255,0.4); font-size: 14px; font-weight: 600; text-decoration: none; transition: all 0.2s; width: 100%; border: 1px solid rgba(255,255,255,0.08); background: none; cursor: pointer; }
.logout-btn:hover { color: var(--red); border-color: rgba(239,68,68,0.3); background: rgba(239,68,68,0.07); }

/* ── Main ── */
.main { margin-left: var(--sidebar-w); flex: 1; min-height: 100vh; display: flex; flex-direction: column; }
.topbar { background: #fff; border-bottom: 1px solid var(--border); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; position: sticky; top: 0; z-index: 50; }
.topbar-title { font-family: 'Nunito', sans-serif; font-size: 20px; font-weight: 900; color: var(--dark); }
.topbar-title span { color: var(--orange); }
.resume-status { display: flex; align-items: center; gap: 7px; font-size: 13px; font-weight: 600; padding: 7px 14px; border-radius: 20px; }
.resume-status.uploaded { background: #f0fdf4; color: var(--green); }
.resume-status.missing  { background: #fff7ed; color: var(--orange); cursor: pointer; }

.content { padding: 28px 32px; flex: 1; }
.panel { display: none; }
.panel.active { display: block; animation: fadeUp 0.3s ease; }
@keyframes fadeUp { from { opacity:0; transform:translateY(14px); } to { opacity:1; transform:translateY(0); } }

/* ── Welcome banner ── */
.welcome-banner { background: linear-gradient(135deg, var(--dark) 0%, #2d1660 100%); border-radius: 20px; padding: 28px 32px; margin-bottom: 24px; position: relative; overflow: hidden; display: flex; align-items: center; justify-content: space-between; }
.welcome-banner::before { content: ''; position: absolute; top: -60px; right: -60px; width: 220px; height: 220px; border-radius: 50%; background: radial-gradient(circle, rgba(255,107,53,0.25), transparent 70%); }
.welcome-banner::after  { content: ''; position: absolute; bottom: -40px; left: 40%; width: 180px; height: 180px; border-radius: 50%; background: radial-gradient(circle, rgba(124,58,237,0.2), transparent 70%); }
.welcome-text { position: relative; z-index: 1; }
.welcome-greeting { font-size: 13px; color: rgba(255,255,255,0.5); text-transform: uppercase; letter-spacing: 1.5px; margin-bottom: 6px; }
.welcome-name { font-family: 'Nunito', sans-serif; font-size: 28px; font-weight: 900; color: #fff; margin-bottom: 8px; }
.welcome-name span { color: var(--yellow); }
.welcome-sub { font-size: 14px; color: rgba(255,255,255,0.5); }
.welcome-emoji { font-size: 64px; position: relative; z-index: 1; }

/* ── Stats ── */
.stats-grid { display: grid; grid-template-columns: repeat(4,1fr); gap: 16px; margin-bottom: 24px; }
.stat-card { background: #fff; border-radius: 16px; padding: 20px; border: 1px solid var(--border); display: flex; align-items: center; gap: 16px; transition: transform 0.2s, box-shadow 0.2s; }
.stat-card:hover { transform: translateY(-3px); box-shadow: 0 8px 24px rgba(0,0,0,0.08); }
.stat-icon { width: 48px; height: 48px; border-radius: 14px; display: flex; align-items: center; justify-content: center; font-size: 22px; flex-shrink: 0; }
.stat-num { font-family: 'Nunito', sans-serif; font-size: 26px; font-weight: 900; line-height: 1; }
.stat-label { font-size: 12px; color: var(--muted); margin-top: 3px; font-weight: 500; }

/* ── Cards ── */
.card { background: #fff; border-radius: 16px; padding: 22px; border: 1px solid var(--border); margin-bottom: 20px; }
.card-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 18px; }
.card-title { font-family: 'Nunito', sans-serif; font-size: 16px; font-weight: 800; color: var(--dark); }
.two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
.info-list { display: flex; flex-direction: column; gap: 12px; }
.info-row { display: flex; align-items: center; justify-content: space-between; padding: 10px 14px; background: var(--bg); border-radius: 10px; }
.info-label { font-size: 12px; color: var(--muted); font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; }
.info-val { font-size: 14px; font-weight: 700; color: var(--dark); }

/* ── Profile form ── */
.form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
.field { display: flex; flex-direction: column; gap: 6px; }
.field.full { grid-column: 1/-1; }
.field label { font-size: 12px; font-weight: 700; color: var(--muted); text-transform: uppercase; letter-spacing: 0.5px; }
.field input, .field textarea { padding: 11px 14px; border: 2px solid var(--border); border-radius: 10px; font-family: 'Outfit', sans-serif; font-size: 14px; outline: none; transition: all 0.2s; background: var(--bg); color: var(--dark); }
.field input:focus, .field textarea:focus { border-color: var(--orange); box-shadow: 0 0 0 4px rgba(255,107,53,0.1); background: #fff; }

/* ── Buttons ── */
.btn { display: inline-flex; align-items: center; gap: 6px; padding: 10px 20px; border: none; border-radius: 10px; font-family: 'Outfit', sans-serif; font-size: 13px; font-weight: 700; cursor: pointer; transition: all 0.2s; text-decoration: none; }
.btn-primary { background: linear-gradient(135deg, var(--orange), #ff8c42); color: #fff; box-shadow: 0 4px 12px rgba(255,107,53,0.3); }
.btn-primary:hover { transform: translateY(-2px); box-shadow: 0 6px 18px rgba(255,107,53,0.4); }
.btn-ghost { background: var(--bg); color: var(--dark); border: 1.5px solid var(--border); }
.btn-ghost:hover { border-color: var(--orange); color: var(--orange); }
.btn-success { background: linear-gradient(135deg, var(--green), #059669); color: #fff; box-shadow: 0 4px 12px rgba(16,185,129,0.3); }
.btn-success:hover { transform: translateY(-2px); }
.btn-disabled { background: var(--bg); color: var(--muted); border: 1.5px solid var(--border); cursor: not-allowed; }
.btn-save { background: linear-gradient(135deg, var(--purple), #6d28d9); color: #fff; box-shadow: 0 4px 12px rgba(124,58,237,0.3); }
.btn-save:hover { transform: translateY(-2px); }

/* ── Resume upload zone ── */
.upload-zone { border: 2px dashed var(--border); border-radius: 14px; padding: 32px; text-align: center; cursor: pointer; transition: all 0.2s; background: var(--bg); }
.upload-zone:hover { border-color: var(--orange); background: rgba(255,107,53,0.03); }
.upload-zone.has-file { border-color: var(--green); border-style: solid; background: #f0fdf4; }
.upload-icon { font-size: 40px; margin-bottom: 10px; }
.upload-text { font-size: 14px; font-weight: 600; color: var(--dark); margin-bottom: 4px; }
.upload-sub { font-size: 12px; color: var(--muted); }

/* ══════════════════════════════
   JOB CARDS — with Predictor + Countdown
══════════════════════════════ */
.jobs-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px; }
.jobs-count { font-size: 13px; color: var(--muted); margin-top: 2px; }
.search-wrap { position: relative; }
.search-wrap input { padding: 10px 16px 10px 40px; border: 2px solid var(--border); border-radius: 10px; font-family: 'Outfit', sans-serif; font-size: 14px; outline: none; width: 240px; transition: all 0.2s; background: #fff; }
.search-wrap input:focus { border-color: var(--orange); width: 280px; }
.search-wrap::before { content: '🔍'; position: absolute; left: 12px; top: 50%; transform: translateY(-50%); font-size: 14px; }

.job-card { background: #fff; border: 1.5px solid var(--border); border-radius: 16px; padding: 20px 22px; margin-bottom: 16px; transition: all 0.2s; }
.job-card:hover { border-color: var(--orange); box-shadow: 0 6px 20px rgba(255,107,53,0.08); transform: translateY(-2px); }
.job-card-top { display: flex; align-items: flex-start; justify-content: space-between; gap: 16px; margin-bottom: 14px; }
.job-card-left { flex: 1; }
.job-company-row { display: flex; align-items: center; gap: 10px; margin-bottom: 8px; }
.job-company-badge { background: linear-gradient(135deg, var(--blue), var(--purple)); color: #fff; font-size: 11px; font-weight: 800; padding: 4px 10px; border-radius: 6px; }
.job-title-text { font-family: 'Nunito', sans-serif; font-size: 18px; font-weight: 900; color: var(--dark); margin-bottom: 10px; }
.job-tags { display: flex; flex-wrap: wrap; gap: 8px; }
.job-tag { background: var(--bg); border: 1px solid var(--border); border-radius: 8px; padding: 5px 11px; font-size: 12px; font-weight: 600; color: var(--muted); display: flex; align-items: center; gap: 4px; }

/* ── Deadline countdown tags ── */
.deadline-ok     { background: #f0fdf4; color: var(--green);  border-color: #bbf7d0; }
.deadline-soon   { background: #fffbeb; color: var(--amber);  border-color: #fde68a; }
.deadline-urgent { background: #fff1f2; color: var(--red);    border-color: #fecdd3; animation: urgentPulse 1.5s ease-in-out infinite; }
.deadline-closed { background: #f3f4f6; color: var(--muted);  border-color: var(--border); }
@keyframes urgentPulse { 0%,100%{opacity:1} 50%{opacity:0.6} }

/* ── Match score section ── */
.job-card-bottom { border-top: 1px solid var(--border); padding-top: 14px; margin-top: 2px; display: flex; align-items: center; justify-content: space-between; gap: 16px; flex-wrap: wrap; }
.match-section { display: flex; align-items: center; gap: 12px; flex: 1; min-width: 200px; }
.match-label-wrap { flex-shrink: 0; }
.match-score-num { font-family: 'Nunito', sans-serif; font-size: 20px; font-weight: 900; line-height: 1; }
.match-score-label { font-size: 11px; font-weight: 600; color: var(--muted); margin-top: 1px; }
.match-bar-wrap { flex: 1; }
.match-bar-track { height: 8px; background: var(--border); border-radius: 4px; overflow: hidden; margin-bottom: 4px; }
.match-bar-fill { height: 100%; border-radius: 4px; transition: width 1s ease; }
.match-bar-text { font-size: 11px; color: var(--muted); font-weight: 600; }
.match-badge { display: inline-flex; align-items: center; gap: 4px; font-size: 11px; font-weight: 700; padding: 4px 10px; border-radius: 20px; }

/* ── Resume nudge on job card ── */
.resume-nudge { background: #fff7ed; border: 1px solid #fed7aa; border-radius: 10px; padding: 10px 14px; font-size: 12px; color: #92400e; display: flex; align-items: center; gap: 8px; margin-top: 12px; cursor: pointer; transition: background 0.2s; }
.resume-nudge:hover { background: #ffedd5; }

/* ── Applications table ── */
.app-table { width: 100%; border-collapse: collapse; font-size: 13px; }
.app-table th { text-align: left; padding: 10px 16px; font-size: 11px; font-weight: 700; color: var(--muted); text-transform: uppercase; letter-spacing: 1px; background: var(--bg); border-bottom: 2px solid var(--border); }
.app-table td { padding: 14px 16px; border-bottom: 1px solid var(--border); vertical-align: middle; }
.app-table tr:last-child td { border-bottom: none; }
.app-table tr:hover td { background: #fafaf9; }
.badge { display: inline-flex; font-size: 11px; font-weight: 700; padding: 4px 10px; border-radius: 20px; text-transform: uppercase; letter-spacing: 0.5px; }
.badge-applied     { background: #eff6ff; color: var(--blue); }
.badge-shortlisted { background: #fffbeb; color: #d97706; }
.badge-selected    { background: #f0fdf4; color: var(--green); }
.badge-rejected    { background: #fef2f2; color: var(--red); }

/* ── App items in overview ── */
.app-item { display: flex; align-items: center; gap: 14px; padding: 12px 0; border-bottom: 1px solid var(--border); }
.app-item:last-child { border-bottom: none; }
.app-company-icon { width: 38px; height: 38px; border-radius: 10px; background: linear-gradient(135deg, var(--blue), var(--purple)); display: flex; align-items: center; justify-content: center; font-size: 16px; flex-shrink: 0; color: #fff; font-weight: 700; }
.app-title { font-size: 14px; font-weight: 700; }
.app-company { font-size: 12px; color: var(--muted); margin-top: 1px; }

/* ── Empty state ── */
.empty-state { text-align: center; padding: 60px 20px; color: var(--muted); }
.empty-icon { font-size: 52px; margin-bottom: 14px; }
.empty-title { font-family: 'Nunito', sans-serif; font-size: 18px; font-weight: 800; color: var(--dark); margin-bottom: 6px; }
.empty-sub { font-size: 14px; }
</style>
</head>
<body>

<%
  Map<String, Object> profile            = (Map<String, Object>) request.getAttribute("profile");
  List<Map<String, Object>> jobs         = (List<Map<String, Object>>) request.getAttribute("jobs");
  List<Map<String, Object>> applications = (List<Map<String, Object>>) request.getAttribute("applications");
  Set<Integer> appliedJobIds             = (Set<Integer>) request.getAttribute("appliedJobIds");
  String userName  = (String) session.getAttribute("userName");
  boolean hasResume = profile.get("resumePath") != null;
  long selectedCount    = applications.stream().filter(a -> "selected".equals(a.get("status"))).count();
  long shortlistedCount = applications.stream().filter(a -> "shortlisted".equals(a.get("status"))).count();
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
    <div class="sidebar-avatar">👤</div>
    <div class="sidebar-name"><%= userName %></div>
    <div class="sidebar-role">Student</div>
  </div>
  <div class="nav-section-label" style="margin-top:8px;">Menu</div>
  <button class="nav-item active" onclick="showPanel('overview', this)"><span class="nav-icon">🏠</span> Overview</button>
  <button class="nav-item" onclick="showPanel('profile', this)"><span class="nav-icon">👤</span> My Profile</button>
  <button class="nav-item" onclick="showPanel('jobs', this)"><span class="nav-icon">💼</span> Browse Jobs</button>
  <button class="nav-item" onclick="showPanel('applications', this)"><span class="nav-icon">📋</span> My Applications</button>
  <div class="sidebar-bottom">
    <a href="<%= request.getContextPath() %>/logout" class="logout-btn"><span>🚪</span> Logout</a>
  </div>
</aside>

<!-- ══ MAIN ══ -->
<div class="main">
  <div class="topbar">
    <div class="topbar-title" id="topbar-title">👋 Good to see you, <span><%= userName.split(" ")[0] %>!</span></div>
    <div>
      <% if (hasResume) { %>
        <div class="resume-status uploaded">✅ Resume Uploaded</div>
      <% } else { %>
        <div class="resume-status missing" onclick="showPanel('profile', null)">⚠️ Upload Resume</div>
      <% } %>
    </div>
  </div>

  <div class="content">

    <!-- ══ OVERVIEW ══ -->
    <div class="panel active" id="panel-overview">
      <div class="welcome-banner">
        <div class="welcome-text">
          <div class="welcome-greeting">Student Dashboard</div>
          <div class="welcome-name">Hello, <span><%= userName.split(" ")[0] %>!</span> 👋</div>
          <div class="welcome-sub">Your placement journey at a glance.</div>
        </div>
        <div class="welcome-emoji">🚀</div>
      </div>

      <div class="stats-grid">
        <div class="stat-card"><div class="stat-icon" style="background:#fff7ed;">💼</div><div><div class="stat-num" style="color:var(--orange);"><%= jobs.size() %></div><div class="stat-label">Jobs Available</div></div></div>
        <div class="stat-card"><div class="stat-icon" style="background:#eff6ff;">📨</div><div><div class="stat-num" style="color:var(--blue);"><%= applications.size() %></div><div class="stat-label">Applied</div></div></div>
        <div class="stat-card"><div class="stat-icon" style="background:#fffbeb;">⭐</div><div><div class="stat-num" style="color:#d97706;"><%= shortlistedCount %></div><div class="stat-label">Shortlisted</div></div></div>
        <div class="stat-card"><div class="stat-icon" style="background:#f0fdf4;">🏆</div><div><div class="stat-num" style="color:var(--green);"><%= selectedCount %></div><div class="stat-label">Selected</div></div></div>
      </div>

      <div class="two-col">
        <div class="card">
          <div class="card-header">
            <div class="card-title">👤 Profile Snapshot</div>
            <button class="btn btn-ghost" style="padding:6px 14px;font-size:12px;" onclick="showPanel('profile',null)">Edit →</button>
          </div>
          <div class="info-list">
            <div class="info-row"><span class="info-label">Branch</span><span class="info-val"><%= profile.getOrDefault("branch","Not set") %></span></div>
            <div class="info-row"><span class="info-label">CGPA</span><span class="info-val" style="color:var(--green);"><%= profile.getOrDefault("cgpa","—") %></span></div>
            <div class="info-row"><span class="info-label">Grad Year</span><span class="info-val"><%= profile.getOrDefault("graduationYear","—") %></span></div>
            <div class="info-row"><span class="info-label">Resume</span><span class="info-val">
              <% if (hasResume) { %><a href="<%= request.getContextPath() %>/<%= profile.get("resumePath") %>" target="_blank" style="color:var(--green);text-decoration:none;">✅ View</a>
              <% } else { %><span style="color:var(--orange);">⚠️ Missing</span><% } %>
            </span></div>
          </div>
        </div>
        <div class="card">
          <div class="card-header">
            <div class="card-title">📋 Recent Applications</div>
            <button class="btn btn-ghost" style="padding:6px 14px;font-size:12px;" onclick="showPanel('applications',null)">View All →</button>
          </div>
          <% if (applications.isEmpty()) { %>
            <div style="text-align:center;padding:24px;color:var(--muted);font-size:14px;">No applications yet.<br/>
              <button onclick="showPanel('jobs',null)" style="color:var(--orange);font-weight:700;background:none;border:none;cursor:pointer;margin-top:8px;font-size:14px;">Browse Jobs →</button>
            </div>
          <% } else { int shown=0; for (Map<String,Object> app:applications) { if(shown++>=3) break;
               String st=(String)app.get("status"); String ini=app.get("companyName").toString().substring(0,1).toUpperCase(); %>
            <div class="app-item">
              <div class="app-company-icon"><%= ini %></div>
              <div style="flex:1;"><div class="app-title"><%= app.get("jobTitle") %></div><div class="app-company"><%= app.get("companyName") %></div></div>
              <span class="badge badge-<%= st %>"><%= st %></span>
            </div>
          <% }} %>
        </div>
      </div>
    </div>

    <!-- ══ PROFILE ══ -->
    <div class="panel" id="panel-profile">
      <div style="display:flex;align-items:center;gap:20px;margin-bottom:28px;">
        <div style="width:72px;height:72px;border-radius:20px;background:linear-gradient(135deg,var(--purple),var(--pink));display:flex;align-items:center;justify-content:center;font-size:34px;">👤</div>
        <div><div style="font-family:'Nunito',sans-serif;font-size:22px;font-weight:900;"><%= userName %></div><div style="font-size:13px;color:var(--muted);margin-top:2px;">Student · CampusConnect</div></div>
      </div>
      <div class="card">
        <div class="card-header"><div class="card-title">✏️ Academic Details</div></div>
        <form action="<%= request.getContextPath() %>/student/update-profile" method="post">
          <div class="form-grid">
            <div class="field"><label>Branch / Department</label><input type="text" name="branch" value="<%= profile.getOrDefault("branch","") %>" placeholder="e.g. Computer Science"/></div>
            <div class="field"><label>CGPA</label><input type="number" name="cgpa" step="0.01" min="0" max="10" value="<%= profile.getOrDefault("cgpa","") %>" placeholder="e.g. 8.5"/></div>
            <div class="field"><label>Graduation Year</label><input type="number" name="graduationYear" min="2020" max="2030" value="<%= profile.getOrDefault("graduationYear","") %>" placeholder="e.g. 2025"/></div>
            <div class="field"><label>Skills (comma separated)</label><input type="text" name="skills" value="<%= profile.getOrDefault("skills","") %>" placeholder="e.g. Java, SQL, HTML, CSS"/></div>
          </div>
          <br/><button type="submit" class="btn btn-save">💾 Save Profile</button>
        </form>
      </div>
      <div class="card">
        <div class="card-header">
          <div class="card-title">📄 Resume</div>
          <% if (hasResume) { %><a href="<%= request.getContextPath() %>/<%= profile.get("resumePath") %>" target="_blank" class="btn btn-ghost" style="padding:6px 14px;font-size:12px;">👁️ View Current</a><% } %>
        </div>
        <div class="upload-zone <%= hasResume ? "has-file" : "" %>" onclick="document.getElementById('resumeFile').click()">
          <div class="upload-icon"><%= hasResume ? "✅" : "📄" %></div>
          <div class="upload-text"><%= hasResume ? "Resume uploaded! Click to replace" : "Click to upload your resume" %></div>
          <div class="upload-sub">PDF only · Max 5MB</div>
        </div>
        <form action="<%= request.getContextPath() %>/student/upload-resume" method="post" enctype="multipart/form-data" id="resumeForm">
          <input type="file" name="resume" id="resumeFile" accept=".pdf" style="display:none;" onchange="document.getElementById('resumeForm').submit()"/>
        </form>
      </div>
    </div>

    <!-- ══ JOBS ══ -->
    <div class="panel" id="panel-jobs">
      <div class="jobs-header">
        <div>
          <div style="font-family:'Nunito',sans-serif;font-size:22px;font-weight:900;">Available Jobs</div>
          <div class="jobs-count"><%= jobs.size() %> openings · sorted by best match for you</div>
        </div>
        <div class="search-wrap">
          <input type="text" id="jobSearch" placeholder="Search jobs..." onkeyup="filterJobs(this.value)"/>
        </div>
      </div>

      <% if (jobs.isEmpty()) { %>
        <div class="empty-state"><div class="empty-icon">🔍</div><div class="empty-title">No jobs posted yet</div><div class="empty-sub">Check back soon — companies are joining!</div></div>
      <% } else {
          for (Map<String, Object> job : jobs) {
            int jobId = (int) job.get("jobId");
            boolean alreadyApplied = appliedJobIds.contains(jobId);
            String initial = job.get("companyName").toString().substring(0,1).toUpperCase();
            int matchScore = (int) job.get("matchScore");
            String matchLabel = (String) job.get("matchLabel");
            String matchColor = (String) job.get("matchColor");
            String deadlineLabel = (String) job.get("deadlineLabel");
            String deadlineCss   = (String) job.get("deadlineCss");
      %>
      <div class="job-card" data-title="<%= job.get("title") %>" data-company="<%= job.get("companyName") %>">

        <!-- Top section -->
        <div class="job-card-top">
          <div class="job-card-left">
            <div class="job-company-row">
              <div class="job-company-badge"><%= initial %></div>
              <span style="font-size:13px;font-weight:700;color:var(--muted);"><%= job.get("companyName") %></span>
            </div>
            <div class="job-title-text"><%= job.get("title") %></div>
            <div class="job-tags">
              <% if (job.get("location") != null) { %><span class="job-tag">📍 <%= job.get("location") %></span><% } %>
              <% if ((double)job.get("packageLpa") > 0) { %><span class="job-tag">💰 <%= job.get("packageLpa") %> LPA</span><% } %>
              <span class="job-tag">🎓 CGPA <%= job.get("eligibilityCgpa") %>+</span>
              <!-- ✅ DEADLINE COUNTDOWN -->
              <span class="job-tag <%= deadlineCss %>">⏰ <%= deadlineLabel %></span>
            </div>
            <p style="font-size:13px;color:var(--muted);line-height:1.6;margin-top:10px;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;">
              <%= job.get("description") %>
            </p>
          </div>
          <!-- Apply button -->
          <div style="flex-shrink:0;">
            <% if (alreadyApplied) { %>
              <button class="btn btn-disabled" disabled>✓ Applied</button>
            <% } else { %>
              <form action="<%= request.getContextPath() %>/student/apply" method="post">
                <input type="hidden" name="jobId" value="<%= jobId %>"/>
                <button type="submit" class="btn btn-success">Apply Now →</button>
              </form>
            <% } %>
          </div>
        </div>

        <!-- ✅ PLACEMENT PREDICTOR BAR -->
        <div class="job-card-bottom">
          <div class="match-section">
            <div class="match-label-wrap">
              <div class="match-score-num" style="color:<%= matchColor %>;"><%= matchScore %>%</div>
              <div class="match-score-label">Match Score</div>
            </div>
            <div class="match-bar-wrap">
              <div class="match-bar-track">
                <div class="match-bar-fill" style="width:<%= matchScore %>%; background:<%= matchColor %>;"></div>
              </div>
              <div class="match-bar-text"><%= matchLabel %></div>
            </div>
          </div>
          <span class="match-badge" style="background:<%= matchColor %>22; color:<%= matchColor %>; border:1px solid <%= matchColor %>44;">
            <%= matchScore >= 60 ? "✅" : matchScore >= 40 ? "⚡" : "📈" %> <%= matchLabel %>
          </span>
        </div>

        <!-- Resume nudge if not uploaded -->
        <% if (!hasResume) { %>
          <div class="resume-nudge" onclick="showPanel('profile', null)">
            📄 <strong>Upload your resume</strong> to strengthen your application for this job →
          </div>
        <% } %>

      </div>
      <% } } %>
    </div>

    <!-- ══ APPLICATIONS ══ -->
    <div class="panel" id="panel-applications">
      <div style="font-family:'Nunito',sans-serif;font-size:22px;font-weight:900;margin-bottom:20px;">
        My Applications <span style="font-size:14px;font-weight:600;color:var(--muted);margin-left:10px;"><%= applications.size() %> total</span>
      </div>
      <% if (applications.isEmpty()) { %>
        <div class="empty-state">
          <div class="empty-icon">📭</div>
          <div class="empty-title">No applications yet</div>
          <div class="empty-sub">Start applying to jobs to see your progress here!</div>
          <button onclick="showPanel('jobs',null)" class="btn btn-primary" style="margin-top:20px;">Browse Jobs →</button>
        </div>
      <% } else { %>
        <div class="card" style="padding:0;overflow:hidden;">
          <table class="app-table">
            <thead><tr><th>Job</th><th>Applied On</th><th>Status</th></tr></thead>
            <tbody>
            <% for (Map<String,Object> app : applications) { String status=(String)app.get("status"); %>
              <tr>
                <td><div style="font-weight:700;"><%= app.get("jobTitle") %></div><div style="font-size:12px;color:var(--muted);"><%= app.get("companyName") %></div></td>
                <td style="color:var(--muted);font-size:13px;"><%= app.get("appliedAt") %></td>
                <td><span class="badge badge-<%= status %>"><%= status.toUpperCase() %></span></td>
              </tr>
            <% } %>
            </tbody>
          </table>
        </div>
      <% } %>
    </div>

  </div>
</div>

<script>
  const topbarTitles = {
    overview:     "👋 Good to see you, <%= userName.split(" ")[0] %>!",
    profile:      "👤 My Profile",
    jobs:         "💼 Browse Jobs",
    applications: "📋 My Applications"
  };

  function showPanel(id, btn) {
    document.querySelectorAll('.panel').forEach(p => p.classList.remove('active'));
    document.querySelectorAll('.nav-item').forEach(b => b.classList.remove('active'));
    document.getElementById('panel-' + id).classList.add('active');
    document.getElementById('topbar-title').innerHTML = topbarTitles[id] || '';
    if (btn) btn.classList.add('active');
    else document.querySelectorAll('.nav-item').forEach(b => {
      if (b.getAttribute('onclick') && b.getAttribute('onclick').includes("'" + id + "'")) b.classList.add('active');
    });
  }

  function filterJobs(query) {
    const q = query.toLowerCase();
    document.querySelectorAll('.job-card').forEach(card => {
      const title   = (card.dataset.title || '').toLowerCase();
      const company = (card.dataset.company || '').toLowerCase();
      card.style.display = (title.includes(q) || company.includes(q)) ? '' : 'none';
    });
  }
</script>
</body>
</html>
