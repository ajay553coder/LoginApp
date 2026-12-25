<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>LoginApp — Register</title>
  <style>
    :root {
      --bg-dark: #090d16;
      --surface: rgba(255, 255, 255, 0.04);
      --border: rgba(255, 255, 255, 0.1);
      --text-main: #f8fafc;
      --text-muted: #94a3b8;
      --accent-1: #6366f1;
      --accent-2: #06b6d4;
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
        radial-gradient(circle at 15% 20%, rgba(99, 102, 241, 0.22) 0%, transparent 45%),
        radial-gradient(circle at 85% 80%, rgba(6, 182, 212, 0.18) 0%, transparent 45%);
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
      text-decoration: none;
      font-weight: 600;
      border-radius: 10px;
      transition: all 0.25s ease;
      cursor: pointer;
    }

    .btn-sm {
      padding: 0.6rem 1.25rem;
      font-size: 0.9rem;
    }

    .btn-ghost {
      color: var(--text-main);
      background: transparent;
      border: 1px solid var(--border);
    }

    .btn-ghost:hover {
      background: rgba(255, 255, 255, 0.08);
      border-color: rgba(255, 255, 255, 0.25);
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

    .register-section {
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 2rem;
    }

    .register-card {
      width: 100%;
      max-width: 460px;
      padding: 3rem 2.5rem;
      border-radius: 28px;
      background: var(--surface);
      border: 1px solid var(--border);
      backdrop-filter: blur(18px);
      box-shadow: 0 30px 60px rgba(0, 0, 0, 0.45);
    }

    .card-header {
      text-align: center;
      margin-bottom: 2.25rem;
    }

    .badge {
      display: inline-block;
      padding: 0.4rem 1rem;
      margin-bottom: 1.25rem;
      border-radius: 999px;
      background: rgba(99, 102, 241, 0.14);
      border: 1px solid rgba(99, 102, 241, 0.35);
      color: #a5b4fc;
      font-size: 0.8rem;
      font-weight: 600;
      letter-spacing: 0.02em;
    }

    h1 {
      font-size: 2rem;
      font-weight: 800;
      letter-spacing: -0.03em;
      margin-bottom: 0.5rem;
    }

    h1 span {
      background: linear-gradient(90deg, #818cf8, #22d3ee);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .subtitle {
      font-size: 0.95rem;
      color: var(--text-muted);
    }

    .form-row {
      display: grid;
      grid-template-columns: 1.8fr 1fr;
      gap: 1rem;
    }

    .form-group {
      margin-bottom: 1.25rem;
    }

    .form-group label {
      display: block;
      font-size: 0.88rem;
      font-weight: 600;
      color: #cbd5e1;
      margin-bottom: 0.5rem;
    }

    .form-group input {
      width: 100%;
      padding: 0.9rem 1.1rem;
      border-radius: 12px;
      border: 1px solid var(--border);
      background: rgba(9, 13, 22, 0.55);
      color: var(--text-main);
      font-size: 0.95rem;
      outline: none;
      transition: all 0.25s ease;
    }

    .form-group input::placeholder {
      color: #64748b;
    }

    .form-group input:focus {
      border-color: var(--accent-1);
      background: rgba(9, 13, 22, 0.85);
      box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.18);
    }

    .btn-submit {
      width: 100%;
      padding: 0.95rem;
      margin-top: 0.5rem;
      font-size: 1rem;
      border-radius: 12px;
    }

    .switch-link {
      text-align: center;
      margin-top: 1.75rem;
      font-size: 0.9rem;
      color: var(--text-muted);
    }

    .switch-link a {
      color: #a5b4fc;
      text-decoration: none;
      font-weight: 600;
      transition: color 0.2s ease;
    }

    .switch-link a:hover {
      color: #22d3ee;
      text-decoration: underline;
    }

    .footer {
      text-align: center;
      padding: 1.5rem;
      font-size: 0.85rem;
      color: #64748b;
    }

    @media (max-width: 600px) {
      .navbar {
        padding: 1.25rem;
      }

      .register-card {
        padding: 2.25rem 1.5rem;
      }

      .form-row {
        grid-template-columns: 1fr;
        gap: 0;
      }
    }
  </style>
</head>
<body>

  <header class="navbar">
    <a href="/index" class="brand">
      <span class="brand-icon">L</span>
      <span>LoginApp</span>
    </a>
    <div class="nav-actions">
      <a href="/index" class="btn btn-sm btn-ghost">Home</a>
      <a href="/login" class="btn btn-sm btn-primary">Login</a>
    </div>
  </header>

  <main class="register-section">
    <section class="register-card">
      <div class="card-header">
        <div class="badge">Get Started</div>
        <h1>Create <span>Account</span></h1>
        <p class="subtitle">Join LoginApp by filling in your details below</p>
      </div>

      <form action="register" method="post">
        <div class="form-row">
          <div class="form-group">
            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" placeholder="John Doe" required>
          </div>

          <div class="form-group">
            <label for="age">Age</label>
            <input type="number" id="age" name="age" placeholder="25" min="1" max="120" required>
          </div>
        </div>

        <div class="form-group">
          <label for="email">Email Address</label>
          <input type="email" id="email" name="email" placeholder="you@example.com" required>
        </div>

        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" id="password" name="password" placeholder="Create a strong password" required>
        </div>

        <button type="submit" class="btn btn-primary btn-submit">Register</button>
      </form>

      <p class="switch-link">
        Already have an account? <a href="/login">Login here</a>
      </p>
    </section>
  </main>

  <footer class="footer">
    &copy; 2026 LoginApp. All rights reserved.
  </footer>

</body>
</html>