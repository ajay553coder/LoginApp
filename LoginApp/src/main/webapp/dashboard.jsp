<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>LoginApp — Dashboard</title>
  <style>
    :root {
      --bg-dark: #090d16;
      --surface: rgba(255, 255, 255, 0.04);
      --surface-hover: rgba(255, 255, 255, 0.07);
      --border: rgba(255, 255, 255, 0.1);
      --text-main: #f8fafc;
      --text-muted: #94a3b8;
      --accent-1: #6366f1;
      --accent-2: #06b6d4;
      --danger: #f43f5e;
      --success: #10b981;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Inter', 'Segoe UI', system-ui, -apple-system, sans-serif;
    }

    body {
      min-height: 100vh;
      background-color: var(--bg-dark);
      background-image:
        radial-gradient(circle at 12% 18%, rgba(99, 102, 241, 0.2) 0%, transparent 45%),
        radial-gradient(circle at 88% 82%, rgba(6, 182, 212, 0.16) 0%, transparent 45%);
      color: var(--text-main);
      display: flex;
      flex-direction: column;
    }

    .navbar {
      width: 100%;
      max-width: 1200px;
      margin: 0 auto;
      padding: 1.5rem 2rem;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 0.75rem;
      font-size: 1.35rem;
      font-weight: 800;
      letter-spacing: -0.03em;
      color: var(--text-main);
      text-decoration: none;
    }

    .brand-icon {
      width: 38px;
      height: 38px;
      border-radius: 10px;
      background: linear-gradient(135deg, var(--accent-1), var(--accent-2));
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.1rem;
      font-weight: 900;
      color: #ffffff;
      box-shadow: 0 8px 24px rgba(99, 102, 241, 0.4);
    }

    .nav-actions {
      display: flex;
      align-items: center;
      gap: 0.85rem;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 0.5rem;
      text-decoration: none;
      font-weight: 600;
      border-radius: 10px;
      transition: all 0.25s ease;
      cursor: pointer;
    }

    .btn-sm {
      padding: 0.6rem 1.2rem;
      font-size: 0.9rem;
    }

    .btn-ghost {
      color: var(--text-main);
      background: var(--surface);
      border: 1px solid var(--border);
    }

    .btn-ghost:hover {
      background: rgba(255, 255, 255, 0.1);
      border-color: rgba(255, 255, 255, 0.25);
      transform: translateY(-2px);
    }

    .btn-danger {
      color: #fda4af;
      background: rgba(244, 63, 94, 0.12);
      border: 1px solid rgba(244, 63, 94, 0.3);
    }

    .btn-danger:hover {
      color: #ffffff;
      background: var(--danger);
      border-color: var(--danger);
      box-shadow: 0 8px 22px rgba(244, 63, 94, 0.35);
      transform: translateY(-2px);
    }

    .btn-primary {
      color: #ffffff;
      background: linear-gradient(135deg, var(--accent-1), #4f46e5);
      border: 1px solid rgba(255, 255, 255, 0.15);
      box-shadow: 0 10px 25px rgba(99, 102, 241, 0.35);
    }

    .btn-primary:hover {
      transform: translateY(-2px);
      box-shadow: 0 14px 32px rgba(99, 102, 241, 0.5);
    }

    .dashboard-container {
      flex: 1;
      width: 100%;
      max-width: 1200px;
      margin: 0 auto;
      padding: 1rem 2rem 3rem;
      display: flex;
      flex-direction: column;
      gap: 1.75rem;
    }

    .welcome-banner {
      padding: 2.25rem 2.5rem;
      border-radius: 24px;
      background: var(--surface);
      border: 1px solid var(--border);
      backdrop-filter: blur(18px);
      box-shadow: 0 24px 50px rgba(0, 0, 0, 0.35);
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 1.5rem;
    }

    .badge {
      display: inline-flex;
      align-items: center;
      gap: 0.45rem;
      padding: 0.35rem 0.9rem;
      margin-bottom: 0.85rem;
      border-radius: 999px;
      background: rgba(16, 185, 129, 0.14);
      border: 1px solid rgba(16, 185, 129, 0.35);
      color: #6ee7b7;
      font-size: 0.8rem;
      font-weight: 600;
    }

    .status-dot {
      width: 8px;
      height: 8px;
      border-radius: 50%;
      background: var(--success);
      box-shadow: 0 0 10px var(--success);
    }

    .welcome-banner h1 {
      font-size: clamp(1.75rem, 3vw, 2.35rem);
      font-weight: 800;
      letter-spacing: -0.03em;
      margin-bottom: 0.4rem;
    }

    .welcome-banner h1 span {
      background: linear-gradient(90deg, #818cf8, #22d3ee);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .welcome-banner p {
      color: var(--text-muted);
      font-size: 0.98rem;
    }

    .banner-actions {
      display: flex;
      gap: 0.85rem;
      flex-wrap: wrap;
    }

    .stats-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 1.25rem;
    }

    .stat-card {
      padding: 1.5rem;
      border-radius: 20px;
      background: var(--surface);
      border: 1px solid var(--border);
      backdrop-filter: blur(14px);
      transition: transform 0.25s ease, background 0.25s ease;
    }

    .stat-card:hover {
      transform: translateY(-3px);
      background: var(--surface-hover);
    }

    .stat-label {
      font-size: 0.85rem;
      color: var(--text-muted);
      margin-bottom: 0.6rem;
      font-weight: 500;
    }

    .stat-value {
      font-size: 1.6rem;
      font-weight: 800;
      letter-spacing: -0.02em;
      margin-bottom: 0.3rem;
    }

    .stat-meta {
      font-size: 0.8rem;
      color: #a5b4fc;
      font-weight: 600;
    }

    .content-grid {
      display: grid;
      grid-template-columns: 1fr 1.25fr;
      gap: 1.5rem;
    }

    .panel {
      padding: 2rem;
      border-radius: 24px;
      background: var(--surface);
      border: 1px solid var(--border);
      backdrop-filter: blur(18px);
      box-shadow: 0 20px 45px rgba(0, 0, 0, 0.3);
    }

    .panel-title {
      font-size: 1.15rem;
      font-weight: 700;
      margin-bottom: 1.5rem;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .profile-header {
      display: flex;
      align-items: center;
      gap: 1.25rem;
      padding-bottom: 1.5rem;
      margin-bottom: 1.5rem;
      border-bottom: 1px solid var(--border);
    }

    .avatar {
      width: 68px;
      height: 68px;
      border-radius: 20px;
      background: linear-gradient(135deg, var(--accent-1), var(--accent-2));
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.65rem;
      font-weight: 800;
      color: #ffffff;
      box-shadow: 0 10px 26px rgba(99, 102, 241, 0.35);
      flex-shrink: 0;
    }

    .profile-identity h2 {
      font-size: 1.25rem;
      font-weight: 700;
      margin-bottom: 0.25rem;
    }

    .profile-identity p {
      font-size: 0.9rem;
      color: var(--text-muted);
    }

    .profile-details {
      display: flex;
      flex-direction: column;
      gap: 1rem;
      margin-bottom: 1.75rem;
    }

    .detail-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 0.85rem 1rem;
      border-radius: 12px;
      background: rgba(9, 13, 22, 0.5);
      border: 1px solid var(--border);
      font-size: 0.92rem;
    }

    .detail-key {
      color: var(--text-muted);
      font-weight: 500;
    }

    .detail-val {
      color: var(--text-main);
      font-weight: 600;
    }

    .profile-actions {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 0.85rem;
    }

    .feature-list {
      display: flex;
      flex-direction: column;
      gap: 1rem;
    }

    .feature-card {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 1rem;
      padding: 1.15rem 1.25rem;
      border-radius: 14px;
      background: rgba(9, 13, 22, 0.45);
      border: 1px solid var(--border);
      transition: all 0.25s ease;
    }

    .feature-card:hover {
      border-color: rgba(99, 102, 241, 0.45);
      background: rgba(9, 13, 22, 0.7);
      transform: translateX(4px);
    }

    .feature-info h3 {
      font-size: 0.98rem;
      font-weight: 600;
      margin-bottom: 0.25rem;
    }

    .feature-info p {
      font-size: 0.85rem;
      color: var(--text-muted);
    }

    .pill {
      padding: 0.3rem 0.75rem;
      border-radius: 999px;
      font-size: 0.75rem;
      font-weight: 600;
      white-space: nowrap;
      background: rgba(99, 102, 241, 0.16);
      color: #a5b4fc;
      border: 1px solid rgba(99, 102, 241, 0.3);
    }

    .pill-success {
      background: rgba(16, 185, 129, 0.14);
      color: #6ee7b7;
      border-color: rgba(16, 185, 129, 0.3);
    }

    .footer {
      text-align: center;
      padding: 1.5rem;
      font-size: 0.85rem;
      color: #64748b;
    }

    @media (max-width: 900px) {
      .content-grid {
        grid-template-columns: 1fr;
      }

      .stats-grid {
        grid-template-columns: 1fr;
      }
    }

    @media (max-width: 600px) {
      .navbar {
        padding: 1.25rem;
      }

      .dashboard-container {
        padding: 0.75rem 1.25rem 2.5rem;
      }

      .welcome-banner,
      .panel {
        padding: 1.5rem;
      }

      .profile-actions {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>

  <header class="navbar">
    <a href="/" class="brand">
      <span class="brand-icon">L</span>
      <span>LoginApp</span>
    </a>
    <div class="nav-actions">
      <a href="#profile" class="btn btn-sm btn-ghost">Profile</a>
      <a href="/login" class="btn btn-sm btn-danger">Logout</a>
    </div>
  </header>

  <main class="dashboard-container">
    <section class="welcome-banner">
      <div>
        <div class="badge">
          <span class="status-dot"></span>
          <span>Session Active</span>
        </div>
        <h1>Welcome back, <span>John Doe</span></h1>
        <p>Manage your personal profile, security status, and account activity from one place.</p>
      </div>
      <div class="banner-actions">
        <a href="#profile" class="btn btn-sm btn-primary">View Profile</a>
        <a href="/login" class="btn btn-sm btn-danger">Logout</a>
      </div>
    </section>

    <section class="stats-grid">
      <div class="stat-card">
        <div class="stat-label">Account Status</div>
        <div class="stat-value">Verified</div>
        <div class="stat-meta">All checks passed</div>
      </div>
      <div class="stat-card">
        <div class="stat-label">Profile Completion</div>
        <div class="stat-value">100%</div>
        <div class="stat-meta">Name, Email &amp; Age synced</div>
      </div>
      <div class="stat-card">
        <div class="stat-label">Security Level</div>
        <div class="stat-value">High</div>
        <div class="stat-meta">Protected session</div>
      </div>
    </section>

    <section class="content-grid">
      <div class="panel" id="profile">
        <div class="panel-title">
          <span>Your Profile</span>
          <span class="pill pill-success">Active</span>
        </div>

        <div class="profile-header">
          <div class="avatar">JD</div>
          <div class="profile-identity">
            <h2>John Doe</h2>
            <p>Member since 2026</p>
          </div>
        </div>

        <div class="profile-details">
          <div class="detail-row">
            <span class="detail-key">Full Name</span>
            <span class="detail-val">John Doe</span>
          </div>
          <div class="detail-row">
            <span class="detail-key">Email Address</span>
            <span class="detail-val">you@example.com</span>
          </div>
          <div class="detail-row">
            <span class="detail-key">Age</span>
            <span class="detail-val">25</span>
          </div>
          <div class="detail-row">
            <span class="detail-key">Role</span>
            <span class="detail-val">Standard User</span>
          </div>
        </div>

        <div class="profile-actions">
          <a href="#profile" class="btn btn-sm btn-primary">Edit Profile</a>
          <a href="/login" class="btn btn-sm btn-danger">Logout</a>
        </div>
      </div>

      <div class="panel">
        <div class="panel-title">
          <span>Account Overview</span>
          <span class="pill">Live</span>
        </div>

        <div class="feature-list">
          <div class="feature-card">
            <div class="feature-info">
              <h3>Profile Information</h3>
              <p>Your name, email, and age details are securely stored.</p>
            </div>
            <span class="pill pill-success">Synced</span>
          </div>

          <div class="feature-card">
            <div class="feature-info">
              <h3>Authentication Guard</h3>
              <p>Session stays active until you click the logout button.</p>
            </div>
            <span class="pill">Protected</span>
          </div>

          <div class="feature-card">
            <div class="feature-info">
              <h3>Quick Sign Out</h3>
              <p>Logging out immediately redirects you back to the login page.</p>
            </div>
            <span class="pill">Ready</span>
          </div>

          <div class="feature-card">
            <div class="feature-info">
              <h3>Responsive Workspace</h3>
              <p>Designed to look sharp on desktop, tablet, and mobile screens.</p>
            </div>
            <span class="pill pill-success">Optimized</span>
          </div>
        </div>
      </div>
    </section>
  </main>

  <footer class="footer">
    &copy; 2026 LoginApp. All rights reserved.
  </footer>

</body>
</html>