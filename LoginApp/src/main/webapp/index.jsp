<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>LoginApp — Home</title>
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
      overflow: hidden;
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
      top: 19%;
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
      top: 29.5%;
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

    .nav-pill-link:hover {
      color: #ffffff;
      background: rgba(255, 255, 255, 0.06);
    }

    .status-btn {
      background: rgba(24, 27, 28, 0.88);
      border: 1px solid rgba(255, 255, 255, 0.1);
      color: #e4e4e7;
      font-size: 0.8rem;
      font-weight: 600;
      padding: 0.45rem 0.95rem;
      border-radius: 8px;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 0.45rem;
      transition: border-color 0.2s ease, background 0.2s ease;
    }

    .status-btn:hover {
      color: #ffffff;
      border-color: rgba(255, 255, 255, 0.25);
      background: rgba(36, 40, 42, 0.95);
    }

    .live-dot {
      width: 6px;
      height: 6px;
      border-radius: 50%;
      background-color: #a3e635;
      box-shadow: 0 0 8px #a3e635;
    }

    .hero-section {
      position: relative;
      z-index: 5;
      flex: 1;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      text-align: center;
      padding: 5.5rem 1.5rem 2rem;
    }

    .hero-tag {
      display: inline-block;
      background: rgba(20, 23, 24, 0.85);
      border: 1px solid rgba(255, 255, 255, 0.1);
      color: #d4d4d8;
      font-size: 0.72rem;
      font-weight: 500;
      padding: 0.35rem 1rem;
      border-radius: 999px;
      margin-bottom: 1.35rem;
      backdrop-filter: blur(10px);
    }

    .hero-heading {
      font-size: clamp(2.4rem, 5vw, 3.85rem);
      font-weight: 600;
      letter-spacing: -0.04em;
      line-height: 1.08;
      color: #f4f4f5;
      margin-bottom: 1.15rem;
      max-width: 620px;
    }

    .hero-heading span {
      color: #b4bec0;
    }

    .hero-sub {
      font-size: 0.95rem;
      color: #9ca3af;
      max-width: 440px;
      line-height: 1.6;
      margin-bottom: 2rem;
    }

    .action-group {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 0.75rem;
      flex-wrap: wrap;
      margin-bottom: 2rem;
    }

    .btn-dark-solid {
      background: rgba(28, 32, 34, 0.92);
      border: 1px solid rgba(255, 255, 255, 0.14);
      color: #f4f4f5;
      font-size: 0.86rem;
      font-weight: 600;
      padding: 0.68rem 1.45rem;
      border-radius: 8px;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 0.45rem;
      transition: all 0.2s ease;
    }

    .btn-dark-solid:hover {
      background: #272c2e;
      border-color: rgba(255, 255, 255, 0.3);
      color: #ffffff;
      transform: translateY(-1px);
    }

    .btn-dark-accent {
      background: rgba(22, 26, 28, 0.92);
      border: 1px solid rgba(255, 255, 255, 0.1);
      color: #f4f4f5;
      font-size: 0.86rem;
      font-weight: 600;
      padding: 0.68rem 1.45rem;
      border-radius: 8px;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 0.45rem;
      transition: all 0.2s ease;
    }

    .btn-dark-accent:hover {
      background: rgba(34, 39, 41, 0.95);
      border-color: rgba(99, 102, 241, 0.5);
      color: #ffffff;
      transform: translateY(-1px);
    }

    .badge-icon {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 16px;
      height: 16px;
      border-radius: 4px;
      background: #4f46e5;
      color: #ffffff;
      font-size: 0.65rem;
      font-weight: 800;
    }

    .social-proof {
      display: inline-flex;
      align-items: center;
      gap: 0.75rem;
      text-align: left;
    }

    .avatar-stack {
      display: flex;
      align-items: center;
    }

    .mini-avatar {
      width: 28px;
      height: 28px;
      border-radius: 50%;
      border: 2px solid #0e1111;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 0.68rem;
      font-weight: 700;
      color: #ffffff;
      margin-left: -8px;
    }

    .mini-avatar:first-child {
      margin-left: 0;
      background: #334155;
    }

    .mini-avatar:nth-child(2) {
      background: #475569;
    }

    .mini-avatar:nth-child(3) {
      background: #64748b;
    }

    .proof-text {
      font-size: 0.74rem;
      line-height: 1.35;
      color: #a1a1aa;
    }

    .proof-text a {
      color: #a3e635;
      text-decoration: none;
      font-weight: 600;
    }

    .proof-text a:hover {
      text-decoration: underline;
    }

    @media (max-width: 768px) {
      .nav-pill-box {
        display: none !important;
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
        <span class="brand-avatar d-inline-flex align-items-center justify-content-center">L</span>
        <div class="d-flex flex-column lh-1">
          <span class="text-white fw-semibold" style="font-size: 0.9rem;">LoginApp</span>
          <span class="brand-badge mt-1">Secure Access</span>
        </div>
      </a>

      <nav class="nav-pill-box d-flex align-items-center">
        <a href="/" class="nav-pill-link">Home</a>
        <a href="/login" class="nav-pill-link">Login</a>
        <a href="/register" class="nav-pill-link">Register</a>
      </nav>

      <a href="/login" class="status-btn">
        <span class="live-dot"></span>
        <span>Sign in</span>
      </a>
    </div>
  </header>

  <main class="hero-section">
    <div class="hero-tag">Secure Identity &amp; Access</div>
    <h1 class="hero-heading">
      Simple <span>Authentication</span><br>
      built for speed
    </h1>
    <p class="hero-sub">
      Access your workspace with email and password, or create a new account in seconds with a clean, protected flow.
    </p>

    <div class="action-group">
      <a href="/login" class="btn-dark-solid">
        <span>Login</span>
        <span>&rarr;</span>
      </a>
      <a href="/register" class="btn-dark-accent">
        <span class="badge-icon">R</span>
        <span>Register</span>
      </a>
    </div>

    <div class="social-proof">
      <div class="avatar-stack">
        <span class="mini-avatar">A</span>
        <span class="mini-avatar">S</span>
        <span class="mini-avatar">K</span>
      </div>
      <div class="proof-text">
        <div>Trusted account portal</div>
        <a href="/register">Create free account &rsaquo;</a>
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

    let targetX = 0;
    let targetY = 0;
    let currentX = 0;
    let currentY = 0;

    document.addEventListener('mousemove', function(e) {
      targetX = (e.clientX / window.innerWidth) - 0.5;
      targetY = (e.clientY / window.innerHeight) - 0.5;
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

      requestAnimationFrame(animate);
    }

    animate();
  </script>

</body>
</html>