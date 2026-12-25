
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LoginApp — Home</title>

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

        .btn-lg {
            padding: 0.95rem 2.25rem;
            font-size: 1rem;
            border-radius: 12px;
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

        .hero {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
            text-align: center;
        }

        .hero-card {
            max-width: 720px;
            width: 100%;
            padding: 4rem 2.5rem;
            border-radius: 28px;
            background: var(--surface);
            border: 1px solid var(--border);
            backdrop-filter: blur(18px);
            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.45);
        }

        .badge {
            display: inline-block;
            padding: 0.45rem 1.1rem;
            margin-bottom: 1.75rem;
            border-radius: 999px;
            background: rgba(99, 102, 241, 0.14);
            border: 1px solid rgba(99, 102, 241, 0.35);
            color: #a5b4fc;
            font-size: 0.85rem;
            font-weight: 600;
            letter-spacing: 0.02em;
        }

        h1 {
            font-size: clamp(2.4rem, 5vw, 3.85rem);
            line-height: 1.12;
            font-weight: 800;
            letter-spacing: -0.04em;
            margin-bottom: 1.25rem;
        }

        h1 span {
            background: linear-gradient(90deg, #818cf8, #22d3ee);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        p {
            font-size: 1.1rem;
            line-height: 1.7;
            color: var(--text-muted);
            max-width: 520px;
            margin: 0 auto 2.5rem;
        }

        .cta-group {
            display: flex;
            justify-content: center;
            gap: 1rem;
            flex-wrap: wrap;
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

            .hero-card {
                padding: 3rem 1.5rem;
            }

            .cta-group .btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

    <header class="navbar">

        <a href="<%= request.getContextPath() %>/" class="brand">
            <span class="brand-icon">L</span>
            <span>LoginApp</span>
        </a>

        <div class="nav-actions">
            <a href="<%= request.getContextPath() %>/login"
               class="btn btn-sm btn-ghost">Login</a>

            <a href="<%= request.getContextPath() %>/register"
               class="btn btn-sm btn-primary">Register</a>
        </div>

    </header>

    <main class="hero">

        <section class="hero-card">

            <div class="badge">Welcome to LoginApp</div>

            <h1>Simple, Fast &amp; <span>Secure Access</span></h1>

            <p>
                Manage your account with confidence. Sign in to your existing workspace
                or create a brand-new account in seconds.
            </p>

            <div class="cta-group">

                <a href="<%= request.getContextPath() %>/login"
                   class="btn btn-lg btn-primary">Login</a>

                <a href="<%= request.getContextPath() %>/register"
                   class="btn btn-lg btn-ghost">Register</a>

            </div>

        </section>

    </main>

    <footer class="footer">
        &copy; 2026 LoginApp. All rights reserved.
    </footer>

</body>
</html>