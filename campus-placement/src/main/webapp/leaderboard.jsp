<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>Company Leaderboard — CampusConnect</title>
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
<style>
:root{--orange:#ff6b35;--yellow:#ffd23f;--purple:#7c3aed;--teal:#0d9488;--pink:#ec4899;--blue:#3b82f6;--green:#10b981;--red:#ef4444;--bg:#f8f7ff;--dark:#1a0a2e;--muted:#6b7280;--border:#e5e7eb;--sidebar-w:240px}
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Outfit',sans-serif;background:var(--bg);color:var(--dark);min-height:100vh;display:flex}
.sidebar{width:var(--sidebar-w);background:var(--dark);min-height:100vh;position:fixed;top:0;left:0;display:flex;flex-direction:column;z-index:100;padding:0 0 24px;overflow:hidden}
.sidebar::before{content:'';position:absolute;top:-80px;right:-80px;width:200px;height:200px;border-radius:50%;background:radial-gradient(circle,rgba(255,107,53,.2),transparent 70%);pointer-events:none}
.sidebar-logo{padding:24px 20px 20px;border-bottom:1px solid rgba(255,255,255,.07);margin-bottom:8px}
.sidebar-logo-inner{display:flex;align-items:center;gap:10px}
.logo-icon{width:36px;height:36px;border-radius:10px;background:linear-gradient(135deg,var(--orange),var(--yellow));display:flex;align-items:center;justify-content:center;font-size:18px}
.logo-text{font-family:'Nunito',sans-serif;font-size:17px;font-weight:900;color:#fff}
.logo-text span{color:var(--orange)}
.sidebar-bottom{margin-top:auto;padding:0 12px}
.back-btn{display:flex;align-items:center;gap:10px;padding:11px 16px;border-radius:10px;color:rgba(255,255,255,.55);font-size:14px;font-weight:600;text-decoration:none;transition:all .2s;border:1px solid rgba(255,255,255,.08);background:none;margin-bottom:8px}
.back-btn:hover{color:#fff;background:rgba(255,255,255,.06)}
.logout-btn{display:flex;align-items:center;gap:10px;padding:11px 16px;border-radius:10px;color:rgba(255,255,255,.4);font-size:14px;font-weight:600;text-decoration:none;transition:all .2s;width:100%;border:1px solid rgba(255,255,255,.08);background:none;cursor:pointer}
.logout-btn:hover{color:var(--red);border-color:rgba(239,68,68,.3);background:rgba(239,68,68,.07)}
.main{margin-left:var(--sidebar-w);flex:1;min-height:100vh;display:flex;flex-direction:column}
.topbar{background:#fff;border-bottom:1px solid var(--border);padding:16px 32px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:50}
.topbar-title{font-family:'Nunito',sans-serif;font-size:20px;font-weight:900;color:var(--dark)}
.topbar-title span{color:var(--orange)}
.content{padding:28px 32px;flex:1;animation:fadeUp .3s ease}
@keyframes fadeUp{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}

/* ── HERO ── */
.hero{background:linear-gradient(135deg,#1a0a2e 0%,#0d3d2b 100%);border-radius:20px;padding:32px;margin-bottom:28px;position:relative;overflow:hidden;display:flex;align-items:center;justify-content:space-between}
.hero::before{content:'';position:absolute;top:-60px;right:-60px;width:220px;height:220px;border-radius:50%;background:radial-gradient(circle,rgba(255,215,63,.2),transparent 70%)}
.hero-text{position:relative;z-index:1}
.hero-sub{font-size:12px;color:rgba(255,255,255,.45);text-transform:uppercase;letter-spacing:2px;margin-bottom:8px}
.hero-title{font-family:'Nunito',sans-serif;font-size:30px;font-weight:900;color:#fff;margin-bottom:6px}
.hero-title span{color:var(--yellow)}
.hero-desc{font-size:14px;color:rgba(255,255,255,.5)}
.hero-emoji{font-size:72px;position:relative;z-index:1}

/* ── TOP 3 PODIUM ── */
.podium{display:grid;grid-template-columns:1fr 1.1fr 1fr;gap:12px;margin-bottom:28px;align-items:end}
.podium-card{border-radius:16px;padding:24px 20px;text-align:center;position:relative;border:2px solid transparent}
.podium-card.gold{background:linear-gradient(145deg,#fffbeb,#fef3c7);border-color:#fbbf24;order:2}
.podium-card.silver{background:linear-gradient(145deg,#f9fafb,#f3f4f6);border-color:#9ca3af;order:1}
.podium-card.bronze{background:linear-gradient(145deg,#fff7ed,#ffedd5);border-color:#f97316;order:3}
.podium-rank{font-size:36px;margin-bottom:8px}
.podium-name{font-family:'Nunito',sans-serif;font-size:15px;font-weight:900;color:var(--dark);margin-bottom:12px}
.podium-stat{font-family:'Nunito',sans-serif;font-size:26px;font-weight:900;margin-bottom:2px}
.podium-stat-label{font-size:11px;color:var(--muted);font-weight:600}
.podium-meta{display:flex;justify-content:center;gap:12px;margin-top:12px;flex-wrap:wrap}
.podium-chip{font-size:11px;font-weight:700;padding:3px 9px;border-radius:20px}

/* ── FULL TABLE ── */
.card{background:#fff;border-radius:16px;border:1px solid var(--border);overflow:hidden;margin-bottom:20px}
.card-header{display:flex;align-items:center;justify-content:space-between;padding:20px 22px 0}
.card-title{font-family:'Nunito',sans-serif;font-size:16px;font-weight:800;color:var(--dark)}
.search-wrap{position:relative}
.search-wrap input{padding:8px 14px 8px 36px;border:2px solid var(--border);border-radius:10px;font-family:'Outfit',sans-serif;font-size:13px;outline:none;width:200px;transition:all .2s;background:var(--bg)}
.search-wrap input:focus{border-color:var(--orange);width:240px}
.search-wrap::before{content:'🔍';position:absolute;left:10px;top:50%;transform:translateY(-50%);font-size:12px}
table{width:100%;border-collapse:collapse;font-size:13px;margin-top:16px}
th{text-align:left;padding:10px 20px;font-size:11px;font-weight:700;color:var(--muted);text-transform:uppercase;letter-spacing:1px;background:var(--bg);border-bottom:2px solid var(--border)}
td{padding:14px 20px;border-bottom:1px solid var(--border);vertical-align:middle}
tr:last-child td{border-bottom:none}
tr:hover td{background:#fafaf9}

/* ── RANK CELL ── */
.rank-num{font-family:'Nunito',sans-serif;font-size:18px;font-weight:900;color:var(--muted)}
.rank-num.r1{color:#f59e0b}
.rank-num.r2{color:#9ca3af}
.rank-num.r3{color:#f97316}
.company-initial{width:36px;height:36px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:15px;color:#fff;font-weight:800;background:linear-gradient(135deg,var(--teal),var(--blue));flex-shrink:0}
.company-cell{display:flex;align-items:center;gap:10px}
.company-name-text{font-weight:700;color:var(--dark);font-size:14px}

/* ── BAR CHART CELL ── */
.bar-cell{min-width:120px}
.bar-wrap{display:flex;align-items:center;gap:8px}
.bar-bg{flex:1;height:7px;background:#e5e7eb;border-radius:4px;overflow:hidden}
.bar-fill{height:100%;border-radius:4px;transition:width .8s ease}
.bar-val{font-size:12px;font-weight:700;color:var(--dark);white-space:nowrap;min-width:28px}

/* ── RATE BADGE ── */
.rate-badge{display:inline-flex;align-items:center;gap:3px;font-size:12px;font-weight:700;padding:4px 10px;border-radius:20px}
.rate-badge.high{background:#f0fdf4;color:var(--green)}
.rate-badge.mid{background:#fffbeb;color:#d97706}
.rate-badge.low{background:#fef2f2;color:var(--red)}
</style>
</head>
<body>

<%
  List<Map<String,Object>> leaderboard = (List<Map<String,Object>>) request.getAttribute("leaderboard");
  String userRole = (String) session.getAttribute("userRole");

  // find max selected for bar scaling
  int maxSelected = 1;
  for(Map<String,Object> r : leaderboard){
    int sel = ((Number)r.get("totalSelected")).intValue();
    if(sel > maxSelected) maxSelected = sel;
  }
%>

<!-- SIDEBAR -->
<aside class="sidebar">
  <div class="sidebar-logo">
    <div class="sidebar-logo-inner">
      <div class="logo-icon">🎓</div>
      <div class="logo-text">Campus<span>Connect</span></div>
    </div>
  </div>
  <div class="sidebar-bottom">
    <a href="<%= request.getContextPath() %>/<%= "student".equals(userRole)?"student":"company" %>/dashboard" class="back-btn">← Back to Dashboard</a>
    <a href="<%= request.getContextPath() %>/logout" class="logout-btn"><span>🚪</span> Logout</a>
  </div>
</aside>

<!-- MAIN -->
<div class="main">
  <div class="topbar">
    <div class="topbar-title">🏆 Company <span>Leaderboard</span></div>
    <div style="font-size:13px;color:var(--muted);"><%= leaderboard.size() %> companies ranked</div>
  </div>

  <div class="content">

    <div class="hero">
      <div class="hero-text">
        <div class="hero-sub">CampusConnect Rankings</div>
        <div class="hero-title">Company <span>Leaderboard</span> 🏆</div>
        <div class="hero-desc">Ranked by total students selected, then average package.</div>
      </div>
      <div class="hero-emoji">🥇</div>
    </div>

    <%-- ── TOP 3 PODIUM ── --%>
    <% if(leaderboard.size() >= 3){ %>
    <div class="podium">
      <%
        String[] podiumClass = {"gold","silver","bronze"};
        String[] podiumMedal = {"🥇","🥈","🥉"};
        int[] podiumOrder    = {1,0,2}; // display: silver, gold, bronze
        for(int pi=0;pi<3;pi++){
          int idx=podiumOrder[pi];
          Map<String,Object> r=leaderboard.get(idx);
          double rate=r.get("selectionRate")!=null?((Number)r.get("selectionRate")).doubleValue():0;
      %>
      <div class="podium-card <%= podiumClass[idx] %>">
        <div class="podium-rank"><%= podiumMedal[idx] %></div>
        <div class="podium-name"><%= r.get("companyName") %></div>
        <div class="podium-stat" style="color:<%= idx==0?"#f59e0b":idx==1?"#9ca3af":"#f97316" %>;">
          <%= r.get("totalSelected") %>
        </div>
        <div class="podium-stat-label">Students Selected</div>
        <div class="podium-meta">
          <span class="podium-chip" style="background:#f0fdf4;color:var(--green);">💰 <%= r.get("avgPackage") %> LPA avg</span>
          <span class="podium-chip" style="background:#eff6ff;color:var(--blue);">📋 <%= r.get("totalJobs") %> jobs</span>
        </div>
      </div>
      <% } %>
    </div>
    <% } %>

    <%-- ── FULL TABLE ── --%>
    <div class="card">
      <div class="card-header">
        <div class="card-title">📋 All Companies</div>
        <div class="search-wrap">
          <input type="text" placeholder="Search..." onkeyup="filterLeaderboard(this.value)"/>
        </div>
      </div>
      <table id="lbTable">
        <thead>
          <tr>
            <th>Rank</th>
            <th>Company</th>
            <th>Jobs Posted</th>
            <th>Total Applicants</th>
            <th>Students Selected</th>
            <th>Avg Package</th>
            <th>Selection Rate</th>
          </tr>
        </thead>
        <tbody>
        <% for(Map<String,Object> r:leaderboard){
            int rank=((Number)r.get("rank")).intValue();
            int sel=((Number)r.get("totalSelected")).intValue();
            int totalApps=((Number)r.get("totalApplicants")).intValue();
            double rate=r.get("selectionRate")!=null?((Number)r.get("selectionRate")).doubleValue():0;
            double avg=r.get("avgPackage")!=null?((Number)r.get("avgPackage")).doubleValue():0;
            int barPct=maxSelected>0?(int)(sel*100.0/maxSelected):0;
            String rateCss=rate>=50?"high":rate>=25?"mid":"low";
            String initial=r.get("companyName").toString().substring(0,1).toUpperCase();
            String rankCss=rank==1?"r1":rank==2?"r2":rank==3?"r3":"";
        %>
        <tr>
          <td><span class="rank-num <%= rankCss %>">#<%= rank %></span></td>
          <td>
            <div class="company-cell">
              <div class="company-initial"><%= initial %></div>
              <div class="company-name-text"><%= r.get("companyName") %></div>
            </div>
          </td>
          <td style="font-weight:700;color:var(--dark);"><%= r.get("totalJobs") %></td>
          <td style="color:var(--blue);font-weight:700;"><%= totalApps %></td>
          <td>
            <div class="bar-cell">
              <div class="bar-wrap">
                <div class="bar-bg"><div class="bar-fill" style="width:<%= barPct %>%;background:var(--green);"></div></div>
                <div class="bar-val" style="color:var(--green);"><%= sel %></div>
              </div>
            </div>
          </td>
          <td style="font-weight:700;color:var(--purple);">
            <%= avg>0?String.format("%.1f LPA",avg):"—" %>
          </td>
          <td>
            <span class="rate-badge <%= rateCss %>">
              <%= rate>0?String.format("%.1f%%",rate):"—" %>
            </span>
          </td>
        </tr>
        <% } %>
        </tbody>
      </table>
    </div>

  </div>
</div>

<script>
function filterLeaderboard(q){
  q=q.toLowerCase();
  document.querySelectorAll('#lbTable tbody tr').forEach(row=>{
    row.style.display=row.innerText.toLowerCase().includes(q)?'':'none';
  });
}
</script>
</body>
</html>
