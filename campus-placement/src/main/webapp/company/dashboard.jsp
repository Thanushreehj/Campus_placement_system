<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>Company Dashboard — CampusConnect</title>
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
<style>
:root {
  --green:  #10b981; --teal: #0d9488; --orange: #ff6b35; --yellow: #ffd23f;
  --blue: #3b82f6; --purple: #7c3aed; --red: #ef4444;
  --bg: #f0fdf8; --dark: #052e16; --muted: #6b7280; --border: #e5e7eb;
  --sidebar-w: 240px;
}
* { box-sizing: border-box; margin: 0; padding: 0; }
body { font-family: 'Outfit', sans-serif; background: var(--bg); color: var(--dark); min-height: 100vh; display: flex; }

.sidebar { width: var(--sidebar-w); background: var(--dark); min-height: 100vh; position: fixed; top: 0; left: 0; display: flex; flex-direction: column; z-index: 100; padding-bottom: 24px; overflow: hidden; }
.sidebar::before { content: ''; position: absolute; top: -80px; right: -80px; width: 200px; height: 200px; border-radius: 50%; background: radial-gradient(circle, rgba(16,185,129,0.2), transparent 70%); pointer-events: none; }
.sidebar-logo { padding: 24px 20px 20px; border-bottom: 1px solid rgba(255,255,255,0.07); margin-bottom: 8px; }
.sidebar-logo-inner { display: flex; align-items: center; gap: 10px; }
.logo-icon { width: 36px; height: 36px; border-radius: 10px; background: linear-gradient(135deg, var(--green), var(--teal)); display: flex; align-items: center; justify-content: center; font-size: 18px; }
.logo-text { font-family: 'Nunito', sans-serif; font-size: 17px; font-weight: 900; color: #fff; }
.logo-text span { color: var(--green); }
.sidebar-user { padding: 16px 20px; margin: 0 12px 16px; background: rgba(255,255,255,0.05); border-radius: 12px; border: 1px solid rgba(255,255,255,0.08); }
.sidebar-avatar { width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg, var(--green), var(--teal)); display: flex; align-items: center; justify-content: center; font-size: 18px; margin-bottom: 8px; }
.sidebar-name { font-size: 14px; font-weight: 700; color: #fff; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.sidebar-role { font-size: 11px; color: rgba(255,255,255,0.4); text-transform: uppercase; letter-spacing: 1px; margin-top: 2px; }
.nav-section-label { font-size: 10px; font-weight: 700; color: rgba(255,255,255,0.25); text-transform: uppercase; letter-spacing: 1.5px; padding: 0 20px; margin-bottom: 6px; }
.nav-item { display: flex; align-items: center; gap: 12px; padding: 11px 20px; cursor: pointer; color: rgba(255,255,255,0.55); font-size: 14px; font-weight: 600; transition: all 0.2s; border: none; background: none; width: 100%; text-align: left; margin-bottom: 2px; position: relative; }
.nav-item:hover { color: #fff; background: rgba(255,255,255,0.06); }
.nav-item.active { color: #fff; background: rgba(16,185,129,0.15); }
.nav-item.active::before { content: ''; position: absolute; left: 0; top: 0; bottom: 0; width: 3px; background: var(--green); border-radius: 0 2px 2px 0; }
.nav-icon { font-size: 18px; width: 22px; text-align: center; }
.sidebar-bottom { margin-top: auto; padding: 0 12px; }
.logout-btn { display: flex; align-items: center; gap: 10px; padding: 11px 16px; border-radius: 10px; color: rgba(255,255,255,0.4); font-size: 14px; font-weight: 600; text-decoration: none; transition: all 0.2s; width: 100%; border: 1px solid rgba(255,255,255,0.08); background: none; cursor: pointer; }
.logout-btn:hover { color: var(--red); border-color: rgba(239,68,68,0.3); background: rgba(239,68,68,0.07); }

.main { margin-left: var(--sidebar-w); flex: 1; min-height: 100vh; display: flex; flex-direction: column; }
.topbar { background: #fff; border-bottom: 1px solid var(--border); padding: 16px 32px; display: flex; align-items: center; justify-content: space-between; position: sticky; top: 0; z-index: 50; }
.topbar-title { font-family: 'Nunito', sans-serif; font-size: 20px; font-weight: 900; color: var(--dark); }
.status-pill { display: flex; align-items: center; gap: 7px; font-size: 13px; font-weight: 600; padding: 7px 14px; border-radius: 20px; }
.status-approved { background: #f0fdf4; color: var(--green); }
.status-pending  { background: #fffbeb; color: #d97706; }

.content { padding: 28px 32px; flex: 1; }
.panel { display: none; }
.panel.active { display: block; animation: fadeUp 0.3s ease; }
@keyframes fadeUp { from { opacity:0; transform:translateY(14px); } to { opacity:1; transform:translateY(0); } }

.welcome-banner { background: linear-gradient(135deg, var(--dark) 0%, #064e3b 100%); border-radius: 20px; padding: 28px 32px; margin-bottom: 24px; position: relative; overflow: hidden; display: flex; align-items: center; justify-content: space-between; }
.welcome-banner::before { content: ''; position: absolute; top: -60px; right: -60px; width: 220px; height: 220px; border-radius: 50%; background: radial-gradient(circle, rgba(16,185,129,0.25), transparent 70%); }
.welcome-text { position: relative; z-index: 1; }
.welcome-greeting { font-size: 13px; color: rgba(255,255,255,0.5); text-transform: uppercase; letter-spacing: 1.5px; margin-bottom: 6px; }
.welcome-name { font-family: 'Nunito', sans-serif; font-size: 28px; font-weight: 900; color: #fff; margin-bottom: 8px; }
.welcome-name span { color: var(--yellow); }
.welcome-sub { font-size: 14px; color: rgba(255,255,255,0.5); }
.welcome-emoji { font-size: 64px; position: relative; z-index: 1; }

.stats-grid { display: grid; grid-template-columns: repeat(4,1fr); gap: 16px; margin-bottom: 24px; }
.stat-card { background: #fff; border-radius: 16px; padding: 20px; border: 1px solid var(--border); display: flex; align-items: center; gap: 16px; transition: transform 0.2s, box-shadow 0.2s; }
.stat-card:hover { transform: translateY(-3px); box-shadow: 0 8px 24px rgba(0,0,0,0.08); }
.stat-icon { width: 48px; height: 48px; border-radius: 14px; display: flex; align-items: center; justify-content: center; font-size: 22px; flex-shrink: 0; }
.stat-num { font-family: 'Nunito', sans-serif; font-size: 26px; font-weight: 900; line-height: 1; }
.stat-label { font-size: 12px; color: var(--muted); margin-top: 3px; font-weight: 500; }

.card { background: #fff; border-radius: 16px; padding: 22px; border: 1px solid var(--border); margin-bottom: 20px; }
.card-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 18px; }
.card-title { font-family: 'Nunito', sans-serif; font-size: 16px; font-weight: 800; color: var(--dark); }
.two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
.info-list { display: flex; flex-direction: column; gap: 12px; }
.info-row { display: flex; align-items: center; justify-content: space-between; padding: 10px 14px; background: var(--bg); border-radius: 10px; }
.info-label { font-size: 12px; color: var(--muted); font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; }
.info-val { font-size: 14px; font-weight: 700; }

.warning-bar { background: #fffbeb; border: 1.5px solid #fde68a; border-radius: 14px; padding: 16px 20px; display: flex; align-items: center; gap: 14px; margin-bottom: 24px; font-size: 14px; color: #92400e; }

.form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
.field { display: flex; flex-direction: column; gap: 6px; }
.field.full { grid-column: 1 / -1; }
.field label { font-size: 12px; font-weight: 700; color: var(--muted); text-transform: uppercase; letter-spacing: 0.5px; }
.field input, .field textarea { padding: 11px 14px; border: 2px solid var(--border); border-radius: 10px; font-family: 'Outfit', sans-serif; font-size: 14px; outline: none; transition: all 0.2s; background: var(--bg); color: var(--dark); }
.field input:focus, .field textarea:focus { border-color: var(--green); box-shadow: 0 0 0 4px rgba(16,185,129,0.1); background: #fff; }

.btn { display: inline-flex; align-items: center; gap: 6px; padding: 10px 20px; border: none; border-radius: 10px; font-family: 'Outfit', sans-serif; font-size: 13px; font-weight: 700; cursor: pointer; transition: all 0.2s; text-decoration: none; }
.btn-primary { background: linear-gradient(135deg, var(--green), var(--teal)); color: #fff; box-shadow: 0 4px 12px rgba(16,185,129,0.3); }
.btn-primary:hover { transform: translateY(-2px); }
.btn-ghost { background: var(--bg); color: var(--dark); border: 1.5px solid var(--border); }
.btn-ghost:hover { border-color: var(--green); color: var(--green); }

.job-card { background: #fff; border: 1.5px solid var(--border); border-radius: 16px; padding: 20px 22px; margin-bottom: 14px; transition: all 0.2s; display: flex; justify-content: space-between; align-items: flex-start; }
.job-card:hover { border-color: var(--green); box-shadow: 0 6px 20px rgba(16,185,129,0.1); transform: translateY(-2px); }
.job-title-text { font-family: 'Nunito', sans-serif; font-size: 17px; font-weight: 900; margin-bottom: 10px; }
.job-tags { display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 10px; }
.job-tag { background: var(--bg); border: 1px solid var(--border); border-radius: 8px; padding: 5px 11px; font-size: 12px; font-weight: 600; color: var(--muted); }
.active-badge { background: #f0fdf4; color: var(--green); font-size: 12px; font-weight: 700; padding: 5px 12px; border-radius: 20px; border: 1.5px solid #bbf7d0; white-space: nowrap; }
.inactive-badge { background: #fef2f2; color: var(--red); font-size: 12px; font-weight: 700; padding: 5px 12px; border-radius: 20px; border: 1.5px solid #fecaca; white-space: nowrap; }

.app-table { width: 100%; border-collapse: collapse; font-size: 13px; }
.app-table th { text-align: left; padding: 10px 16px; font-size: 11px; font-weight: 700; color: var(--muted); text-transform: uppercase; letter-spacing: 1px; background: var(--bg); border-bottom: 2px solid var(--border); }
.app-table td { padding: 14px 16px; border-bottom: 1px solid var(--border); vertical-align: middle; }
.app-table tr:last-child td { border-bottom: none; }
.app-table tr:hover td { background: #f9fafb; }

.badge { display: inline-flex; align-items: center; font-size: 11px; font-weight: 700; padding: 4px 10px; border-radius: 20px; text-transform: uppercase; letter-spacing: 0.5px; }
.badge-applied { background: #eff6ff; color: var(--blue); }
.badge-shortlisted { background: #fffbeb; color: #d97706; }
.badge-selected { background: #f0fdf4; color: var(--green); }
.badge-rejected { background: #fef2f2; color: var(--red); }

.status-select { padding: 6px 10px; border: 1.5px solid var(--border); border-radius: 8px; font-family: 'Outfit', sans-serif; font-size: 12px; font-weight: 600; outline: none; background: #fff; cursor: pointer; }
.save-btn { padding: 6px 14px; background: var(--green); color: #fff; border: none; border-radius: 8px; font-size: 12px; font-weight: 700; cursor: pointer; margin-left: 6px; transition: 0.2s; }
.save-btn:hover { background: var(--teal); }
.cgpa-badge { background: #f0fdf4; color: var(--green); font-size: 12px; font-weight: 700; padding: 3px 9px; border-radius: 8px; display: inline-block; }

.empty-state { text-align: center; padding: 60px 20px; color: var(--muted); }
.empty-icon { font-size: 52px; margin-bottom: 14px; }
.empty-title { font-family: 'Nunito', sans-serif; font-size: 18px; font-weight: 800; color: var(--dark); margin-bottom: 6px; }
.empty-sub { font-size: 14px; }
</style>
</head>
<body>

<%
  Map<String, Object> company          = (Map<String, Object>) request.getAttribute("company");
  List<Map<String, Object>> jobs       = (List<Map<String, Object>>) request.getAttribute("jobs");
  List<Map<String, Object>> applicants = (List<Map<String, Object>>) request.getAttribute("applicants");
  String userName = (String) session.getAttribute("userName");
  boolean approved = company.get("approved") != null && (Boolean) company.get("approved");
  long selectedCount    = applicants.stream().filter(a -> "selected".equals(a.get("status"))).count();
  long shortlistedCount = applicants.stream().filter(a -> "shortlisted".equals(a.get("status"))).count();
%>

<aside class="sidebar">
  <div class="sidebar-logo">
    <div class="sidebar-logo-inner">
      <div class="logo-icon">🏢</div>
      <div class="logo-text">Campus<span>Connect</span></div>
    </div>
  </div>
  <div class="sidebar-user">
    <div class="sidebar-avatar">🏢</div>
    <div class="sidebar-name"><%= userName %></div>
    <div class="sidebar-role">Company / HR</div>
  </div>
  <div class="nav-section-label" style="margin-top:8px;">Menu</div>
  <button class="nav-item active" onclick="showPanel('overview', this)"><span class="nav-icon">🏠</span> Overview</button>
  <button class="nav-item" onclick="showPanel('post', this)"><span class="nav-icon">➕</span> Post a Job</button>
  <button class="nav-item" onclick="showPanel('jobs', this)"><span class="nav-icon">💼</span> My Postings</button>
  <button class="nav-item" onclick="showPanel('applicants', this)">
    <span class="nav-icon">👥</span> Applicants
    <% if (applicants.size() > 0) { %>
      <span style="margin-left:auto; background:var(--green); color:#fff; font-size:10px; font-weight:800; padding:2px 7px; border-radius:20px;"><%= applicants.size() %></span>
    <% } %>
  </button>
  <div class="sidebar-bottom">
    <a href="<%= request.getContextPath() %>/logout" class="logout-btn"><span>🚪</span> Logout</a>
  </div>
</aside>

<div class="main">
  <div class="topbar">
    <div class="topbar-title" id="topbar-title">🏢 Company Dashboard</div>
    <% if (approved) { %>
      <div class="status-pill status-approved">✅ Account Approved</div>
    <% } else { %>
      <div class="status-pill status-pending">⏳ Pending Approval</div>
    <% } %>
  </div>

  <div class="content">
    <% if (!approved) { %>
    <div class="warning-bar">
      <span style="font-size:24px;">⚠️</span>
      <div><strong style="display:block; margin-bottom:2px;">Account pending admin approval</strong>
      You can explore the dashboard but cannot post jobs until approved.</div>
    </div>
    <% } %>

    <!-- OVERVIEW -->
    <div class="panel active" id="panel-overview">
      <div class="welcome-banner">
        <div class="welcome-text">
          <div class="welcome-greeting">Company Portal</div>
          <div class="welcome-name">Welcome, <span><%= userName.split(" ")[0] %>!</span> 🏢</div>
          <div class="welcome-sub">Manage postings and find top campus talent.</div>
        </div>
        <div class="welcome-emoji">🌟</div>
      </div>
      <div class="stats-grid">
        <div class="stat-card"><div class="stat-icon" style="background:#f0fdf4;">💼</div><div><div class="stat-num" style="color:var(--green);"><%= jobs.size() %></div><div class="stat-label">Jobs Posted</div></div></div>
        <div class="stat-card"><div class="stat-icon" style="background:#eff6ff;">📨</div><div><div class="stat-num" style="color:var(--blue);"><%= applicants.size() %></div><div class="stat-label">Total Applicants</div></div></div>
        <div class="stat-card"><div class="stat-icon" style="background:#fffbeb;">⭐</div><div><div class="stat-num" style="color:#d97706;"><%= shortlistedCount %></div><div class="stat-label">Shortlisted</div></div></div>
        <div class="stat-card"><div class="stat-icon" style="background:#f0fdf4;">🏆</div><div><div class="stat-num" style="color:var(--green);"><%= selectedCount %></div><div class="stat-label">Selected</div></div></div>
      </div>
      <div class="two-col">
        <div class="card">
          <div class="card-header"><div class="card-title">🏢 Company Info</div></div>
          <div class="info-list">
            <div class="info-row"><span class="info-label">Company</span><span class="info-val"><%= company.getOrDefault("companyName","—") %></span></div>
            <div class="info-row"><span class="info-label">Industry</span><span class="info-val"><%= company.getOrDefault("industry","Not set") %></span></div>
            <div class="info-row"><span class="info-label">Website</span><span class="info-val"><%= company.getOrDefault("website","Not set") %></span></div>
            <div class="info-row"><span class="info-label">Status</span><span class="info-val"><% if(approved){%><span style="color:var(--green);">✅ Approved</span><%}else{%><span style="color:#d97706;">⏳ Pending</span><%}%></span></div>
          </div>
        </div>
        <div class="card">
          <div class="card-header">
            <div class="card-title">📋 Recent Applicants</div>
            <button class="btn btn-ghost" style="padding:6px 14px;font-size:12px;" onclick="showPanel('applicants',null)">View All →</button>
          </div>
          <% if(applicants.isEmpty()){%>
            <div style="text-align:center;padding:24px;color:var(--muted);font-size:14px;">No applicants yet.<br/><button onclick="showPanel('post',null)" style="color:var(--green);font-weight:700;background:none;border:none;cursor:pointer;margin-top:8px;font-size:14px;">Post a Job →</button></div>
          <%} else { int shown=0; for(Map<String,Object> app:applicants){ if(shown++>=4)break; String st=(String)app.get("status"); String ini=app.get("studentName").toString().substring(0,1).toUpperCase();%>
          <div style="display:flex;align-items:center;gap:12px;padding:10px 0;border-bottom:1px solid var(--border);">
            <div style="width:36px;height:36px;border-radius:10px;background:linear-gradient(135deg,var(--blue),var(--purple));display:flex;align-items:center;justify-content:center;color:#fff;font-weight:800;font-size:14px;flex-shrink:0;"><%= ini %></div>
            <div style="flex:1;"><div style="font-size:14px;font-weight:700;"><%= app.get("studentName") %></div><div style="font-size:12px;color:var(--muted);"><%= app.get("jobTitle") %></div></div>
            <span class="badge badge-<%= st %>"><%= st %></span>
          </div>
          <%}}%>
        </div>
      </div>
    </div>

    <!-- POST JOB -->
    <div class="panel" id="panel-post">
      <% if(!approved){%>
        <div class="empty-state"><div class="empty-icon">🔒</div><div class="empty-title">Account Not Approved Yet</div><div class="empty-sub">Please wait for admin approval before posting jobs.</div></div>
      <%} else {%>
      <div class="card">
        <div class="card-header"><div class="card-title">➕ Post a New Job</div></div>
        <form action="<%= request.getContextPath() %>/company/post-job" method="post">
          <div class="form-grid">
            <div class="field"><label>Job Title *</label><input type="text" name="title" placeholder="e.g. Software Engineer" required/></div>
            <div class="field"><label>Location</label><input type="text" name="location" placeholder="e.g. Bengaluru, Remote"/></div>
            <div class="field"><label>Minimum CGPA</label><input type="number" name="eligibilityCgpa" step="0.1" min="0" max="10" placeholder="e.g. 7.5"/></div>
            <div class="field"><label>Package (LPA)</label><input type="number" name="packageLpa" step="0.1" min="0" placeholder="e.g. 12.5"/></div>
            <div class="field"><label>Application Deadline *</label><input type="date" name="deadline" required/></div>
            <div class="field full"><label>Job Description *</label><textarea name="description" rows="5" placeholder="Describe the role, responsibilities and requirements..." required></textarea></div>
          </div>
          <br/><button type="submit" class="btn btn-primary">🚀 Post Job</button>
        </form>
      </div>
      <%}%>
    </div>

    <!-- MY POSTINGS -->
    <div class="panel" id="panel-jobs">
      <% if(jobs.isEmpty()){%>
        <div class="empty-state"><div class="empty-icon">📭</div><div class="empty-title">No jobs posted yet</div><div class="empty-sub">Attract top students by posting your first job!</div><button onclick="showPanel('post',null)" class="btn btn-primary" style="margin-top:20px;">Post First Job →</button></div>
      <%} else { for(Map<String,Object> job:jobs){ boolean isActive=(Boolean)job.get("isActive");%>
      <div class="job-card">
        <div>
          <div class="job-title-text"><%= job.get("title") %></div>
          <div class="job-tags">
            <%if(job.get("location")!=null){%><span class="job-tag">📍 <%= job.get("location") %></span><%}%>
            <%if((double)job.get("packageLpa")>0){%><span class="job-tag">💰 <%= job.get("packageLpa") %> LPA</span><%}%>
            <span class="job-tag">🎓 CGPA <%= job.get("eligibilityCgpa") %>+</span>
            <span class="job-tag">📅 <%= job.get("deadline") %></span>
          </div>
          <div style="font-size:13px;color:var(--muted);line-height:1.5;max-width:600px;"><%= job.get("description") %></div>
        </div>
        <div><%if(isActive){%><span class="active-badge">● Active</span><%}else{%><span class="inactive-badge">● Closed</span><%}%></div>
      </div>
      <%}}%>
    </div>

    <!-- APPLICANTS -->
    <div class="panel" id="panel-applicants">
      <%if(applicants.isEmpty()){%>
        <div class="empty-state"><div class="empty-icon">👥</div><div class="empty-title">No applicants yet</div><div class="empty-sub">Students will appear here once they apply to your jobs.</div></div>
      <%} else {%>
      <div class="card" style="padding:0;overflow:hidden;">
        <table class="app-table">
          <thead><tr><th>Student</th><th>Job Applied</th><th>CGPA</th><th>Resume</th><th>Status</th><th>Update</th></tr></thead>
          <tbody>
          <%for(Map<String,Object> app:applicants){ String status=(String)app.get("status");%>
          <tr>
            <td><div style="font-weight:700;"><%= app.get("studentName") %></div><div style="font-size:12px;color:var(--muted);"><%= app.get("email") %></div></td>
            <td style="font-weight:600;"><%= app.get("jobTitle") %></td>
            <td><span class="cgpa-badge"><%= app.get("cgpa") %></span></td>
            <td><%if(app.get("resumePath")!=null){%><a href="<%= request.getContextPath() %>/<%= app.get("resumePath") %>" target="_blank" class="btn btn-ghost" style="padding:5px 12px;font-size:12px;">📄 View</a><%}else{%><span style="color:var(--muted);font-size:12px;">No resume</span><%}%></td>
            <td><span class="badge badge-<%= status %>"><%= status.toUpperCase() %></span></td>
            <td>
              <form action="<%= request.getContextPath() %>/company/update-status" method="post" style="display:flex;align-items:center;">
                <input type="hidden" name="applicationId" value="<%= app.get("applicationId") %>"/>
                <select name="status" class="status-select">
                  <option value="applied" <%="applied".equals(status)?"selected":""%>>Applied</option>
                  <option value="shortlisted" <%="shortlisted".equals(status)?"selected":""%>>Shortlisted</option>
                  <option value="selected" <%="selected".equals(status)?"selected":""%>>Selected</option>
                  <option value="rejected" <%="rejected".equals(status)?"selected":""%>>Rejected</option>
                </select>
                <button type="submit" class="save-btn">Save</button>
              </form>
            </td>
          </tr>
          <%}%>
          </tbody>
        </table>
      </div>
      <%}%>
    </div>

  </div>
</div>

<script>
  const titles = {
    overview:'🏢 Company Dashboard', post:'➕ Post a Job',
    jobs:'💼 My Postings', applicants:'👥 Applicants'
  };
  function showPanel(id, btn) {
    document.querySelectorAll('.panel').forEach(p => p.classList.remove('active'));
    document.querySelectorAll('.nav-item').forEach(b => b.classList.remove('active'));
    document.getElementById('panel-' + id).classList.add('active');
    document.getElementById('topbar-title').textContent = titles[id] || '';
    if (btn) btn.classList.add('active');
    else document.querySelectorAll('.nav-item').forEach(b => {
      if (b.getAttribute('onclick') && b.getAttribute('onclick').includes("'" + id + "'")) b.classList.add('active');
    });
  }
</script>
</body>
</html>
