<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>LoginApp — Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      min-height: 100vh;
      background-color: #0e1111;
      color: #f4f4f5;
      font-family: 'Inter', 'Segoe UI', system-ui, -apple-system, sans-serif;
      display: flex;
      flex-direction: column;
      overflow-x: hidden;
      position: relative;
    }

    .glow-scene {
      position: fixed;
      inset: 0;
      pointer-events: none;
      z-index: 0;
      overflow: hidden;
    }

    .orb-core {
      position: absolute;
      top: 14%;
      left: 50%;
      width: 115px;
      height: 115px;
      margin-left: -57.5px;
      border-radius: 50%;
      background: radial-gradient(circle, #ffffff 0%, #e0ffff 38%, rgba(160, 225, 228, 0.5) 68%, transparent 100%);
      box-shadow:
        0 0 55px 22px rgba(255, 255, 255, 0.72),
        0 0 130px 55px rgba(150, 215, 220, 0.35),
        0 0 220px 100px rgba(95, 165, 175, 0.16);
      filter: blur(2px);
      will-change: transform;
    }

    .orb-dot {
      position: absolute;
      top: 25%;
      left: 44.5%;
      width: 9px;
      height: 9px;
      border-radius: 50%;
      background-color: #070909;
      box-shadow: 0 0 8px rgba(0, 0, 0, 0.9);
      z-index: 2;
      will-change: transform;
    }

    .smoke-ring-1 {
      position: absolute;
      top: 50%;
      left: 50%;
      width: 780px;
      height: 540px;
      margin-left: -390px;
      margin-top: -270px;
      border-radius: 44% 56% 52% 48% / 48% 42% 58% 52%;
      border: 2px solid rgba(195, 232, 235, 0.28);
      box-shadow:
        inset 0 0 90px rgba(145, 205, 210, 0.18),
        0 0 70px rgba(130, 195, 200, 0.14);
      filter: blur(6px);
      will-change: transform;
    }

    .smoke-ring-2 {
      position: absolute;
      top: 51%;
      left: 50%;
      width: 660px;
      height: 460px;
      margin-left: -330px;
      margin-top: -230px;
      border-radius: 58% 42% 45% 55% / 52% 58% 42% 48%;
      border: 3px solid rgba(205, 240, 242, 0.22);
      box-shadow:
        inset 0 0 70px rgba(155, 218, 222, 0.14),
        0 0 55px rgba(125, 190, 195, 0.12);
      filter: blur(8px);
      will-change: transform;
    }

    .smoke-trail {
      position: absolute;
      top: 23%;
      left: 50%;
      width: 520px;
      height: 360px;
      margin-left: -312px;
      border-top: 24px solid rgba(215, 245, 248, 0.24);
      border-left: 14px solid rgba(185, 228, 232, 0.18);
      border-radius: 65% 35% 50% 50% / 55% 45% 55% 45%;
      filter: blur(18px);
      will-change: transform;
    }

    .smoke-halo {
      position: absolute;
      top: 52%;
      left: 50%;
      width: 860px;
      height: 580px;
      margin-left: -430px;
      margin-top: -290px;
      border-radius: 50%;
      background: radial-gradient(ellipse at center, rgba(135, 195, 200, 0.11) 0%, rgba(18, 24, 25, 0) 68%);
      will-change: transform;
    }

    .cursor-spot {
      position: fixed;
      width: 280px;
      height: 280px;
      border-radius: 50%;
      background: radial-gradient(circle, rgba(180, 238, 242, 0.11) 0%, transparent 70%);
      pointer-events: none;
      transform: translate(-50%, -50%);
      z-index: 1;
      will-change: left, top;
    }

    .navbar-wrap {
      position: relative;
      z-index: 5;
      padding: 1.25rem 2rem;
    }

    .brand-avatar {
      width: 34px;
      height: 34px;
      border-radius: 50%;
      background: linear-gradient(135deg, #2b3233, #111515);
      border: 1px solid rgba(255, 255, 255, 0.22);
      font-size: 0.9rem;
      font-weight: 800;
      color: #ffffff;
    }

    .brand-badge {
      background-color: #ffffff;
      color: #0e1111;
      font-size: 0.62rem;
      font-weight: 700;
      padding: 0.15rem 0.45rem;
      border-radius: 4px;
      letter-spacing: 0.01em;
    }

    .nav-pill-box {
      background: rgba(24, 27, 28, 0.82);
      border: 1px solid rgba(255, 255, 255, 0.08);
      backdrop-filter: blur(14px);
      border-radius: 10px;
      padding: 0.45rem 0.5rem;
      gap: 0.25rem;
    }

    .nav-pill-link {
      color: #a1a1aa;
      font-size: 0.82rem;
      font-weight: 500;
      text-decoration: none;
      padding: 0.3rem 0.85rem;
      border-radius: 6px;
      transition: color 0.2s ease, background 0.2s ease;
    }

    .nav-pill-link:hover,
    .nav-pill-link.active {
      color: #ffffff;
      background: rgba(255, 255, 255, 0.08);
    }

    .logout-btn {
      background: rgba(34, 18, 22, 0.9);
      border: 1px solid rgba(244, 63, 94, 0.35);
      color: #fda4af;
      font-size: 0.8rem;
      font-weight: 600;
      padding: 0.45rem 0.95rem;
      border-radius: 8px;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 0.45rem;
      transition: all 0.2s ease;
    }

    .logout-btn:hover {
      background: rgba(244, 63, 94, 0.22);
      border-color: rgba(244, 63, 94, 0.7);
      color: #ffffff;
      transform: translateY(-1px);
    }

    .live-dot {
      width: 6px;
      height: 6px;
      border-radius: 50%;
      background-color: #a3e635;
      box-shadow: 0 0 8px #a3e635;
    }

    .danger-dot {
      width: 6px;
      height: 6px;
      border-radius: 50%;
      background-color: #fb7185;
      box-shadow: 0 0 8px #fb7185;
    }

    .dashboard-main {
      position: relative;
      z-index: 5;
      flex: 1;
      width: 100%;
      max-width: 1080px;
      margin: 0 auto;
      padding: 1.5rem 1.5rem 3.5rem;
      display: flex;
      flex-direction: column;
      gap: 1.35rem;
    }

    .glass-outer {
      position: relative;
      padding: 1.5px;
      border-radius: 22px;
      background: linear-gradient(135deg, rgba(200, 240, 244, 0.32), rgba(255, 255, 255, 0.06) 48%, rgba(163, 230, 53, 0.24));
      box-shadow: 0 28px 65px rgba(0, 0, 0, 0.6);
      animation: cardFadeIn 0.55s ease both;
      transition: transform 0.25s ease, box-shadow 0.25s ease;
      will-change: transform;
    }

    .glass-outer:hover {
      box-shadow: 0 34px 75px rgba(0, 0, 0, 0.7), 0 0 48px rgba(160, 225, 228, 0.16);
    }

    @keyframes cardFadeIn {
      from {
        opacity: 0;
        transform: translateY(18px) scale(0.98);
      }
      to {
        opacity: 1;
        transform: translateY(0) scale(1);
      }
    }

    .glass-panel {
      position: relative;
      background: rgba(16, 19, 20, 0.85);
      backdrop-filter: blur(22px);
      border-radius: 20.5px;
      padding: 1.85rem 2rem;
      overflow: hidden;
    }

    .glass-panel::before {
      content: "";
      position: absolute;
      top: 0;
      left: -120%;
      width: 55%;
      height: 100%;
      background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.04), transparent);
      transform: skewX(-20deg);
      animation: shimmer 7s infinite ease-in-out;
      pointer-events: none;
    }

    @keyframes shimmer {
      0%, 65% {
        left: -120%;
      }
      100% {
        left: 180%;
      }
    }

    .hero-tag {
      display: inline-flex;
      align-items: center;
      gap: 0.45rem;
      background: rgba(20, 23, 24, 0.92);
      border: 1px solid rgba(255, 255, 255, 0.1);
      color: #d4d4d8;
      font-size: 0.7rem;
      font-weight: 500;
      padding: 0.3rem 0.9rem;
      border-radius: 999px;
      margin-bottom: 0.85rem;
    }

    .dash-title {
      font-size: clamp(1.75rem, 3.5vw, 2.5rem);
      font-weight: 600;
      letter-spacing: -0.035em;
      color: #f4f4f5;
      margin-bottom: 0.25rem;
    }

    .dash-title span {
      color: #b4bec0;
    }

    .dash-sub {
      color: #9ca3af;
      font-size: 0.9rem;
      margin: 0;
    }

    .action-btn {
      background: rgba(28, 32, 34, 0.92);
      border: 1px solid rgba(255, 255, 255, 0.15);
      color: #f4f4f5;
      font-size: 0.84rem;
      font-weight: 600;
      padding: 0.62rem 1.25rem;
      border-radius: 10px;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 0.45rem;
      transition: all 0.22s ease;
    }

    .action-btn:hover {
      background: #2b3235;
      border-color: rgba(185, 235, 240, 0.45);
      color: #ffffff;
      transform: translateY(-2px);
    }

    .action-btn-danger {
      background: rgba(42, 18, 24, 0.92);
      border: 1px solid rgba(244, 63, 94, 0.4);
      color: #fda4af;
      font-size: 0.84rem;
      font-weight: 600;
      padding: 0.62rem 1.25rem;
      border-radius: 10px;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 0.45rem;
      transition: all 0.22s ease;
    }

    .action-btn-danger:hover {
      background: rgba(244, 63, 94, 0.24);
      border-color: rgba(244, 63, 94, 0.75);
      color: #ffffff;
      transform: translateY(-2px);
    }

    .stat-box {
      background: rgba(11, 14, 15, 0.78);
      border: 1px solid rgba(255, 255, 255, 0.08);
      border-radius: 16px;
      padding: 1.25rem 1.35rem;
      transition: border-color 0.25s ease, transform 0.25s ease;
    }

    .stat-box:hover {
      border-color: rgba(180, 232, 236, 0.35);
      transform: translateY(-2px);
    }

    .stat-label {
      font-size: 0.76rem;
      color: #9ca3af;
      margin-bottom: 0.35rem;
    }

    .stat-value {
      font-size: 1.45rem;
      font-weight: 700;
      color: #f4f4f5;
      letter-spacing: -0.02em;
    }

    .stat-note {
      font-size: 0.74rem;
      color: #a3e635;
      font-weight: 600;
      margin-top: 0.2rem;
    }

    .avatar-box {
      width: 60px;
      height: 60px;
      border-radius: 16px;
      background: linear-gradient(135deg, #2b3233, #111515);
      border: 1px solid rgba(180, 232, 236, 0.35);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.35rem;
      font-weight: 800;
      color: #ffffff;
      flex-shrink: 0;
    }

    .info-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 0.8rem 1rem;
      border-radius: 12px;
      background: rgba(10, 13, 14, 0.78);
      border: 1px solid rgba(255, 255, 255, 0.08);
      font-size: 0.86rem;
      margin-bottom: 0.7rem;
    }

    .info-key {
      color: #9ca3af;
    }

    .info-val {
      color: #f4f4f5;
      font-weight: 600;
    }

    .feature-item {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 1rem;
      padding: 1rem 1.15rem;
      border-radius: 14px;
      background: rgba(10, 13, 14, 0.76);
      border: 1px solid rgba(255, 255, 255, 0.08);
      margin-bottom: 0.75rem;
      transition: border-color 0.22s ease, transform 0.22s ease;
    }

    .feature-item:last-child {
      margin-bottom: 0;
    }

    .feature-item:hover {
      border-color: rgba(180, 232, 236, 0.32);
      transform: translateX(3px);
    }

    .pill-ok {
      background: rgba(163, 230, 53, 0.12);
      border: 1px solid rgba(163, 230, 53, 0.32);
      color: #a3e635;
      font-size: 0.72rem;
      font-weight: 600;
      padding: 0.25rem 0.7rem;
      border-radius: 999px;
      white-space: nowrap;
    }

    .pill-neutral {
      background: rgba(255, 255, 255, 0.06);
      border: 1px solid rgba(255, 255, 255, 0.12);
      color: #d4d4d8;
      font-size: 0.72rem;
      font-weight: 600;
      padding: 0.25rem 0.7rem;
      border-radius: 999px;
      white-space: nowrap;
    }

    @media (max-width: 768px) {
      .nav-pill-box {
        display: none !important;
      }

      .glass-panel {
        padding: 1.4rem 1.25rem;
      }

      .smoke-ring-1 {
        width: 440px;
        height: 360px;
        margin-left: -220px;
        margin-top: -180px;
      }

      .smoke-ring-2 {
        width: 370px;
        height: 300px;
        margin-left: -185px;
        margin-top: -150px;
      }

      .orb-dot {
        left: 36%;
      }
    }
  </style>
</head>
<body>

  <div class="cursor-spot" id="cursorSpot"></div>

  <div class="glow-scene">
    <div class="smoke-halo" id="halo"></div>
    <div class="smoke-ring-1" id="ring1"></div>
    <div class="smoke-ring-2" id="ring2"></div>
    <div class="smoke-trail" id="trail"></div>
    <div class="orb-core" id="orb"></div>
    <div class="orb-dot" id="dot"></div>
  </div>

  <header class="navbar-wrap">
    <div class="container-fluid px-lg-4 d-flex align-items-center justify-content-between">
      <a href="/" class="d-flex align-items-center gap-2 text-decoration-none">
        <span class="brand-avatar d-inline-flex align-items-center justify-content-center" style="width:34px;height:34px;border-radius:50%;font-size:0.9rem;">L</span>
        <div class="d-flex flex-column lh-1">
          <span class="text-white fw-semibold" style="font-size: 0.9rem;">LoginApp</span>
          <span class="brand-badge mt-1">Secure Access</span>
        </div>
      </a>

      <nav class="nav-pill-box d-flex align-items-center">
        <a href="/" class="nav-pill-link">Home</a>
        <a href="/dashboard" class="nav-pill-link active">Dashboard</a>
        <a href="#profile-panel" class="nav-pill-link">Profile</a>
      </nav>

      <a href="/logout" class="logout-btn">
        <span class="danger-dot"></span>
        <span>Logout</span>
      </a>
    </div>
  </header>

  <main class="dashboard-main">
    <div class="glass-outer tilt-card">
      <section class="glass-panel d-flex flex-column flex-lg-row justify-content-between align-items-lg-center gap-3">
        <div>
          <div class="hero-tag">
            <span class="live-dot"></span>
            <span>Authenticated Session</span>
          </div>
          <h1 class="dash-title">Welcome back, <span>${sessionScope.userName != null ? sessionScope.userName : "User"}</span></h1>
          <p class="dash-sub">Manage your account profile, inspect session security, or sign out safely.</p>
        </div>

        <div class="d-flex flex-wrap gap-2">
          <a href="#profile-panel" class="action-btn">Profile &darr;</a>
          <a href="/logout" class="action-btn-danger">Logout &rarr;</a>
        </div>
      </section>
    </div>

    <div class="row g-3">
      <div class="col-md-4">
        <div class="stat-box">
          <div class="stat-label">Account Status</div>
          <div class="stat-value">Active</div>
          <div class="stat-note">Verified session</div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="stat-box">
          <div class="stat-label">Profile Details</div>
          <div class="stat-value">Synced</div>
          <div class="stat-note">Name, email &amp; age</div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="stat-box">
          <div class="stat-label">Access Guard</div>
          <div class="stat-value">Protected</div>
          <div class="stat-note">Redirects on logout</div>
        </div>
      </div>
    </div>

    <div class="row g-4">
      <div class="col-lg-5" id="profile-panel">
        <div class="glass-outer tilt-card h-100">
          <section class="glass-panel h-100 d-flex flex-column justify-content-between">
            <div>
              <div class="d-flex justify-content-between align-items-center mb-3">
                <span class="fw-semibold" style="font-size: 1rem;">Profile</span>
                <span class="pill-ok">Live</span>
              </div>

              <div class="d-flex align-items-center gap-3 pb-3 mb-3" style="border-bottom: 1px solid rgba(255,255,255,0.08);">
                <div class="avatar-box">U</div>
                <div>
                  <div class="fw-bold" style="font-size: 1.1rem;">${sessionScope.userName != null ? sessionScope.userName : "User"}</div>
                  <div class="small" style="color: #9ca3af;">Member Account</div>
                </div>
              </div>

              <div class="info-row">
                <span class="info-key">Name</span>
                <span class="info-val">${sessionScope.userName != null ? sessionScope.userName : "User"}</span>
              </div>
              <div class="info-row">
                <span class="info-key">Email</span>
                <span class="info-val">${sessionScope.userEmail != null ? sessionScope.userEmail : "you@example.com"}</span>
              </div>
              <div class="info-row mb-0">
                <span class="info-key">Age</span>
                <span class="info-val">${sessionScope.userAge != null ? sessionScope.userAge : "--"}</span>
              </div>
            </div>

            <div class="d-flex gap-2 mt-4">
              <a href="/" class="action-btn flex-fill justify-content-center">Home</a>
              <a href="/logout" class="action-btn-danger flex-fill justify-content-center">Logout</a>
            </div>
          </section>
        </div>
      </div>

      <div class="col-lg-7">
        <div class="glass-outer tilt-card h-100">
          <section class="glass-panel h-100">
            <div class="d-flex justify-content-between align-items-center mb-3">
              <span class="fw-semibold" style="font-size: 1rem;">Workspace Controls</span>
              <span class="pill-neutral">LoginApp</span>
            </div>

            <div class="feature-item">
              <div>
                <div class="fw-semibold" style="font-size: 0.92rem;">Profile Verification</div>
                <div class="small" style="color: #9ca3af;">Your registered identity attributes are bound to this session.</div>
              </div>
              <span class="pill-ok">Verified</span>
            </div>

            <div class="feature-item">
              <div>
                <div class="fw-semibold" style="font-size: 0.92rem;">Cursor Reactive Portal</div>
                <div class="small" style="color: #9ca3af;">Ambient glow rings and tilt cards track pointer movement.</div>
              </div>
              <span class="pill-neutral">Active</span>
            </div>

            <div class="feature-item">
              <div>
                <div class="fw-semibold" style="font-size: 0.92rem;">Session Termination</div>
                <div class="small" style="color: #9ca3af;">Clicking Logout invalidates your session and redirects to /login.</div>
              </div>
              <a href="/logout" class="action-btn-danger py-1 px-3">Logout</a>
            </div>
          </section>
        </div>
      </div>
    </div>
  </main>

  <script>
    const orb = document.getElementById('orb');
    const dot = document.getElementById('dot');
    const ring1 = document.getElementById('ring1');
    const ring2 = document.getElementById('ring2');
    const trail = document.getElementById('trail');
    const halo = document.getElementById('halo');
    const cursorSpot = document.getElementById('cursorSpot');
    const tiltCards = document.querySelectorAll('.tilt-card');

    let targetX = 0;
    let targetY = 0;
    let currentX = 0;
    let currentY = 0;

    document.addEventListener('mousemove', function(e) {
      targetX = (e.clientX / window.innerWidth) - 0.5;
      targetY = (e.clientY / window.innerHeight) - 0.5;
      cursorSpot.style.left = e.clientX + 'px';
      cursorSpot.style.top = e.clientY + 'px';
    });

    function animate() {
      currentX += (targetX - currentX) * 0.08;
      currentY += (targetY - currentY) * 0.08;

      orb.style.transform = 'translate(' + (currentX * 140) + 'px, ' + (currentY * 110) + 'px)';
      dot.style.transform = 'translate(' + (currentX * 175) + 'px, ' + (currentY * 135) + 'px)';
      trail.style.transform = 'translate(' + (currentX * 95) + 'px, ' + (currentY * 75) + 'px) rotate(' + (-18 + currentX * 18) + 'deg)';
      ring1.style.transform = 'translate(' + (currentX * 55) + 'px, ' + (currentY * 45) + 'px) rotate(' + (-12 + currentX * 12) + 'deg)';
      ring2.style.transform = 'translate(' + (currentX * -45) + 'px, ' + (currentY * -35) + 'px) rotate(' + (16 - currentX * 14) + 'deg)';
      halo.style.transform = 'translate(' + (currentX * 70) + 'px, ' + (currentY * 55) + 'px)';

      for (let i = 0; i < tiltCards.length; i++) {
        tiltCards[i].style.transform = 'perspective(1100px) rotateY(' + (currentX * 3.5) + 'deg) rotateX(' + (-currentY * 3.5) + 'deg)';
      }

      requestAnimationFrame(animate);
    }

    animate();
  </script>

</body>
</html>