<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>LoginApp — Register</title>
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

    .register-section {
      position: relative;
      z-index: 5;
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 1.5rem 1.25rem 3.5rem;
    }

    .register-card-outer {
      position: relative;
      width: 100%;
      max-width: 450px;
      padding: 1.5px;
      border-radius: 22px;
      background: linear-gradient(135deg, rgba(200, 240, 244, 0.35), rgba(255, 255, 255, 0.06) 45%, rgba(163, 230, 53, 0.28));
      box-shadow:
        0 30px 70px rgba(0, 0, 0, 0.65),
        0 0 40px rgba(135, 200, 205, 0.12);
      animation: cardFadeIn 0.6s ease both;
      transition: transform 0.25s ease, box-shadow 0.25s ease;
      will-change: transform;
    }

    .register-card-outer:hover {
      box-shadow:
        0 35px 80px rgba(0, 0, 0, 0.72),
        0 0 55px rgba(160, 225, 228, 0.2);
    }

    @keyframes cardFadeIn {
      from {
        opacity: 0;
        transform: translateY(22px) scale(0.97);
      }
      to {
        opacity: 1;
        transform: translateY(0) scale(1);
      }
    }

    .register-card {
      position: relative;
      background: rgba(16, 19, 20, 0.84);
      backdrop-filter: blur(22px);
      border-radius: 20.5px;
      padding: 2.35rem 2.2rem;
      overflow: hidden;
    }

    .register-card::before {
      content: "";
      position: absolute;
      top: 0;
      left: -120%;
      width: 60%;
      height: 100%;
      background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.045), transparent);
      transform: skewX(-20deg);
      animation: shimmer 6s infinite ease-in-out;
      pointer-events: none;
    }

    @keyframes shimmer {
      0%, 60% {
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
      background: rgba(20, 23, 24, 0.9);
      border: 1px solid rgba(255, 255, 255, 0.1);
      color: #d4d4d8;
      font-size: 0.7rem;
      font-weight: 500;
      padding: 0.3rem 0.9rem;
      border-radius: 999px;
      margin-bottom: 0.95rem;
    }

    .register-title {
      font-size: 1.9rem;
      font-weight: 600;
      letter-spacing: -0.03em;
      color: #f4f4f5;
      margin-bottom: 0.3rem;
    }

    .register-title span {
      color: #b4bec0;
    }

    .register-sub {
      font-size: 0.86rem;
      color: #9ca3af;
      margin-bottom: 1.65rem;
    }

    .form-grid-2 {
      display: grid;
      grid-template-columns: 1.75fr 1fr;
      gap: 0.85rem;
    }

    .form-label-dark {
      display: block;
      font-size: 0.78rem;
      font-weight: 600;
      color: #d4d4d8;
      margin-bottom: 0.42rem;
      letter-spacing: 0.01em;
    }

    .input-wrap {
      position: relative;
      margin-bottom: 1.15rem;
    }

    .dark-input {
      width: 100%;
      background: rgba(10, 13, 14, 0.82);
      border: 1px solid rgba(255, 255, 255, 0.1);
      color: #f4f4f5;
      border-radius: 10px;
      padding: 0.78rem 1rem;
      font-size: 0.9rem;
      outline: none;
      transition: border-color 0.25s ease, box-shadow 0.25s ease, background 0.25s ease;
    }

    .dark-input::placeholder {
      color: #6b7280;
    }

    .dark-input:focus {
      background: rgba(12, 16, 17, 0.96);
      border-color: rgba(180, 232, 236, 0.55);
      box-shadow:
        0 0 0 3px rgba(155, 220, 225, 0.12),
        0 0 22px rgba(155, 220, 225, 0.15);
    }

    .btn-register-submit {
      width: 100%;
      margin-top: 0.45rem;
      padding: 0.82rem 1.4rem;
      border-radius: 10px;
      background: linear-gradient(135deg, #252b2d 0%, #171b1c 100%);
      border: 1px solid rgba(255, 255, 255, 0.18);
      color: #f4f4f5;
      font-size: 0.92rem;
      font-weight: 600;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 0.5rem;
      cursor: pointer;
      position: relative;
      overflow: hidden;
      transition: all 0.25s ease;
    }

    .btn-register-submit:hover {
      background: linear-gradient(135deg, #30383b 0%, #1d2224 100%);
      border-color: rgba(185, 235, 240, 0.45);
      color: #ffffff;
      transform: translateY(-2px);
      box-shadow: 0 12px 28px rgba(0, 0, 0, 0.45), 0 0 20px rgba(160, 225, 228, 0.16);
    }

    .btn-register-submit:active {
      transform: translateY(0);
    }

    .switch-text {
      text-align: center;
      margin-top: 1.45rem;
      font-size: 0.84rem;
      color: #9ca3af;
    }

    .switch-text a {
      color: #a3e635;
      font-weight: 600;
      text-decoration: none;
    }

    .switch-text a:hover {
      text-decoration: underline;
    }

    @media (max-width: 768px) {
      .nav-pill-box {
        display: none !important;
      }

      .form-grid-2 {
        grid-template-columns: 1fr;
        gap: 0;
      }

      .register-card {
        padding: 2rem 1.5rem;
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
        <span class="brand-avatar d-inline-flex align-items-center justify-content-center">L</span>
        <div class="d-flex flex-column lh-1">
          <span class="text-white fw-semibold" style="font-size: 0.9rem;">LoginApp</span>
          <span class="brand-badge mt-1">Secure Access</span>
        </div>
      </a>

      <nav class="nav-pill-box d-flex align-items-center">
        <a href="/" class="nav-pill-link">Home</a>
        <a href="/login" class="nav-pill-link">Login</a>
        <a href="/register" class="nav-pill-link active">Register</a>
      </nav>

      <a href="/login" class="status-btn">
        <span class="live-dot"></span>
        <span>Sign in</span>
      </a>
    </div>
  </header>

  <main class="register-section">
    <div class="register-card-outer" id="registerCard">
      <section class="register-card">
        <div class="text-center">
          <div class="hero-tag">
            <span class="live-dot"></span>
            <span>New Account</span>
          </div>
          <h1 class="register-title">Create <span>Account</span></h1>
          <p class="register-sub">Fill in your details to join LoginApp</p>
        </div>

        <form action="/register" method="post">
          <div class="form-grid-2">
            <div class="input-wrap">
              <label for="name" class="form-label-dark">Full Name</label>
              <input type="text" id="name" name="name" class="dark-input" placeholder="Your name" required>
            </div>

            <div class="input-wrap">
              <label for="age" class="form-label-dark">Age</label>
              <input type="number" id="age" name="age" class="dark-input" placeholder="22" min="1" max="120" required>
            </div>
          </div>

          <div class="input-wrap">
            <label for="email" class="form-label-dark">Email Address</label>
            <input type="email" id="email" name="email" class="dark-input" placeholder="you@example.com" required>
          </div>

          <div class="input-wrap">
            <label for="password" class="form-label-dark">Password</label>
            <input type="password" id="password" name="password" class="dark-input" placeholder="Create a strong password" required>
          </div>

          <button type="submit" class="btn-register-submit">
            <span>Register</span>
            <span>&rarr;</span>
          </button>
        </form>

        <p class="switch-text">
          Already have an account? <a href="/login">Login here &rsaquo;</a>
        </p>
      </section>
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
    const registerCard = document.getElementById('registerCard');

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
      registerCard.style.transform = 'perspective(900px) rotateY(' + (currentX * 6.5) + 'deg) rotateX(' + (-currentY * 6.5) + 'deg)';

      requestAnimationFrame(animate);
    }

    animate();
  </script>

</body>
</html>