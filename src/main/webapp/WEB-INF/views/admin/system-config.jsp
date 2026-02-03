<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>HR Portal | System Configuration</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        body {
            background-color: #f4f6f9;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        /* Sidebar */
        .sidebar {
            width: 240px;
            height: 100vh;
            background-color: #1f2d3d;
            position: fixed;
            color: #ffffff;
        }

        .sidebar h4 {
            padding: 18px 20px;
            border-bottom: 1px solid #34495e;
            margin: 0;
        }

        .sidebar a {
            color: #cfd8dc;
            padding: 12px 20px;
            display: block;
            text-decoration: none;
            font-size: 14px;
        }

        .sidebar a:hover {
            background-color: #34495e;
            color: #ffffff;
        }

        /* Main */
        .main {
            margin-left: 240px;
            min-height: 100vh;
        }

        .topbar {
            background-color: #ffffff;
            padding: 14px 25px;
            border-bottom: 1px solid #dee2e6;
        }

        .card-kpi {
            border-radius: 10px;
            border: none;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }

        .kpi-icon {
            font-size: 30px;
            opacity: 0.85;
        }

        .table th {
            font-size: 13px;
            color: #6c757d;
        }
    </style>
</head>

<body>

<div class="wrapper">

    <!-- ================= SIDEBAR ================= -->
    <div class="sidebar">
        <h4>HR PORTAL</h4>

        <a href="<c:url value='/admin/dashboard'/>">
            <i class="bi bi-speedometer2"></i> Dashboard
        </a>

        <a href="<c:url value='/admin/employee/list'/>">
            <i class="bi bi-people-fill"></i> Employee Directory
        </a>

        <a href="<c:url value='/admin/leave/list'/>">
            <i class="bi bi-calendar-check"></i> Leave Administration
        </a>
        
        <a href="<c:url value='/admin/attendance/history'/>">
        <i class="bi bi-clock-history"></i> Attendance History
    	</a>

        <a href="<c:url value='/admin/reports'/>">
            <i class="bi bi-bar-chart-line"></i> HR Reports
        </a>

        <a href="<c:url value='/admin/config'/>" class="active">
            <i class="bi bi-gear"></i> System Configuration
        </a>

        <a href="<c:url value='/logout'/>" class="text-danger">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
    </div>

    <!-- ================= MAIN CONTENT ================= -->
    <div class="main">
    
    <!-- TOP BAR -->
    <div class="topbar d-flex justify-content-between align-items-center">
        <h6 class="mb-0">System Configuration</h6>
        <div class="text-muted">
            Logged in as <strong>${sessionScope.loggedInName}</strong>
        </div>
    </div>

        <div class="container-fluid mt-4 px-4">

            <!-- HEADER -->
<div class="d-flex justify-content-between align-items-center mb-4">
    <div>
        <h5 class="mb-0">System Configuration</h5>
        <small class="text-muted">
            Manage global HR system settings and operational rules
        </small>
    </div>
    <a href="<c:url value='/admin/dashboard'/>" class="btn btn-sm btn-outline-secondary">
        <i class="bi bi-arrow-left"></i> Back to Dashboard
    </a>
</div>

<!-- CONFIGURATION MODULES -->
<div class="row g-4">

    <!-- SECURITY -->
    <div class="col-md-4">
        <div class="card p-4 h-100">
            <h6 class="fw-semibold">
                <i class="bi bi-shield-lock"></i> Security & Access Control
            </h6>
            <ul class="list-unstyled mt-3 mb-0">
                <li>• User Roles & Permissions</li>
                <li>• Password Complexity Rules</li>
                <li>• Session Timeout & Login Policy</li>
                <li>• Account Lockout Settings</li>
            </ul>
        </div>
    </div>

    <!-- HR POLICIES -->
    <div class="col-md-4">
        <div class="card p-4 h-100">
            <h6 class="fw-semibold">
                <i class="bi bi-sliders"></i> HR & Leave Policies
            </h6>
            <ul class="list-unstyled mt-3 mb-0">
                <li>• Leave Types & Categories</li>
                <li>• Accrual & Carry Forward Rules</li>
                <li>• Approval Hierarchy</li>
                <li>• Holiday Calendar</li>
            </ul>
        </div>
    </div>

    <!-- COMMUNICATION -->
    <div class="col-md-4">
        <div class="card p-4 h-100">
            <h6 class="fw-semibold">
                <i class="bi bi-envelope"></i> Notifications & Alerts
            </h6>
            <ul class="list-unstyled mt-3 mb-0">
                <li>• Email Notification Templates</li>
                <li>• SMS / System Alerts</li>
                <li>• Automated HR Announcements</li>
                <li>• Reminder Scheduling</li>
            </ul>
        </div>
    </div>

    <!-- ATTENDANCE -->
    <div class="col-md-4">
        <div class="card p-4 h-100">
            <h6 class="fw-semibold">
                <i class="bi bi-clock"></i> Attendance Rules
            </h6>
            <ul class="list-unstyled mt-3 mb-0">
                <li>• Office Working Hours</li>
                <li>• Grace Time & Late Marking</li>
                <li>• Half-Day / Full-Day Logic</li>
                <li>• Overtime Policy</li>
            </ul>
        </div>
    </div>

    <!-- SYSTEM -->
    <div class="col-md-4">
        <div class="card p-4 h-100">
            <h6 class="fw-semibold">
                <i class="bi bi-gear-wide-connected"></i> System Preferences
            </h6>
            <ul class="list-unstyled mt-3 mb-0">
                <li>• Date & Time Zone</li>
                <li>• Default Language</li>
                <li>• File Upload Limits</li>
                <li>• Data Retention Policy</li>
            </ul>
        </div>
    </div>

    <!-- AUDIT -->
    <div class="col-md-4">
        <div class="card p-4 h-100">
            <h6 class="fw-semibold">
                <i class="bi bi-journal-text"></i> Audit & Logs
            </h6>
            <ul class="list-unstyled mt-3 mb-0">
                <li>• Configuration Change Logs</li>
                <li>• User Activity Tracking</li>
                <li>• Login & Access History</li>
                <li>• Compliance Monitoring</li>
            </ul>
        </div>
    </div>

</div>

<!-- WARNING NOTE -->
<div class="alert alert-warning mt-4">
    <strong>Important:</strong> Changes made in system configuration impact all users and system behavior.
    Ensure modifications are reviewed and approved before applying in production.
</div>


            <!-- NOTE -->
            <div class="alert alert-warning mt-4">
                System configuration changes affect all users. Access should be restricted to administrators only.
            </div>

        </div>

    </div>

</div>

</body>
</html>
