<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>HR Portal | Employee & Leave Management</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <!-- Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background: #f4f6f9;
        }

        /* HEADER */
        header {
            background: #1f2d3d;
        }

        header a {
            color: #ffffff !important;
            font-weight: 500;
            text-decoration: none;
        }

        /* HERO */
        .hero-section {
            padding: 90px 20px;
            background: linear-gradient(120deg, #1f2d3d, #0d6efd);
            color: white;
            text-align: center;
        }

        .hero-title {
            font-size: 46px;
            font-weight: 700;
        }

        /* CARDS */
        .feature-card, .workflow-step {
            border-radius: 14px;
            background: #ffffff;
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
            padding: 28px;
            transition: all .3s ease;
            height: 100%;
        }

        .feature-card:hover, .workflow-step:hover {
            transform: translateY(-6px);
        }

        .section-title {
            font-weight: 700;
            color: #1f2d3d;
        }

        /* FOOTER */
        footer {
            background: #1f2d3d;
            color: #cfd8dc;
            text-align: center;
            padding: 30px 10px;
            margin-top: 70px;
        }
    </style>
</head>

<body>

<!-- ================= HEADER ================= -->
<header class="shadow">
    <div class="container d-flex align-items-center justify-content-between py-3">
        <div class="d-flex align-items-center">
            <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
                 style="width:48px; margin-right:12px;" />
            <h3 class="m-0" style="color: white;">HR PORTAL</h3>
        </div>
        <nav>
            <a href="#modules" class="me-4">Modules</a>
            <a href="#workflow" class="me-4">Workflow</a>
            <a href="/login" class="btn btn-outline-light btn-sm px-4">
                Login
            </a>
        </nav>
    </div>
</header>

<!-- ================= HERO ================= -->
<section class="hero-section">
    <h1 class="hero-title">Enterprise HR Portal</h1>
    <p class="mt-3 fs-5">
        A centralized platform to manage Employees, Leave, Attendance,
        and HR operations securely and efficiently.
    </p>
    <a href="/login" class="btn btn-light btn-lg mt-4 px-5 text-primary fw-semibold">
        Access HR System
    </a>
</section>

<!-- ================= MODULES ================= -->
<section id="modules" class="container mt-5">
    <h2 class="text-center section-title mb-4">Core HR Modules</h2>

    <div class="row g-4">

        <div class="col-md-3">
            <div class="feature-card text-center">
                <i class="fa-solid fa-users fa-3x text-primary mb-3"></i>
                <h5>Employee Management</h5>
                <p>Maintain employee profiles, departments, roles, and reporting hierarchy.</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="feature-card text-center">
                <i class="fa-solid fa-calendar-check fa-3x text-success mb-3"></i>
                <h5>Leave Management</h5>
                <p>Apply, approve, track leaves with automated approval workflow.</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="feature-card text-center">
                <i class="fa-solid fa-chart-line fa-3x text-warning mb-3"></i>
                <h5>Reports & Analytics</h5>
                <p>View HR reports, employee trends, and leave statistics.</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="feature-card text-center">
                <i class="fa-solid fa-gear fa-3x text-secondary mb-3"></i>
                <h5>HR Utilities</h5>
                <p>Role management, configurations, and administrative utilities.</p>
            </div>
        </div>

    </div>
</section>

<!-- ================= WORKFLOW ================= -->
<section id="workflow" class="container mt-5">
    <h2 class="text-center section-title mb-4">HR Process Workflow</h2>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="workflow-step text-center">
                <i class="fa-solid fa-file-pen fa-3x text-primary mb-3"></i>
                <h5>Employee Request</h5>
                <p>Employees submit leave or HR requests through the portal.</p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="workflow-step text-center">
                <i class="fa-solid fa-user-check fa-3x text-success mb-3"></i>
                <h5>Manager Approval</h5>
                <p>Managers review requests and take approval actions.</p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="workflow-step text-center">
                <i class="fa-solid fa-bell fa-3x text-warning mb-3"></i>
                <h5>Status Notification</h5>
                <p>Employees receive real-time status updates and alerts.</p>
            </div>
        </div>

    </div>
</section>

<!-- ================= FOOTER ================= -->
<footer>
    <p class="mb-1">cdac @ 2025 HR Portal</p>
    <small>Secure Scalable Enterprise Ready</small>
</footer>

</body>
</html>
