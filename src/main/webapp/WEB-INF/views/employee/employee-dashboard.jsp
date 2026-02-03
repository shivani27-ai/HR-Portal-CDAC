<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html>
<head>
    <title>HR Portal | Employee Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        body {
            background-color: #f4f6f9;
        }

        .sidebar {
            width: 220px;
            height: 100vh;
            background-color: #2c3e50;
            position: fixed;
            color: #fff;
        }

        .sidebar h5 {
            padding: 18px;
            border-bottom: 1px solid #34495e;
        }

        .sidebar a {
            color: #dcdde1;
            padding: 12px 18px;
            display: block;
            text-decoration: none;
        }

        .sidebar a:hover {
            background-color: #34495e;
            color: #fff;
        }

        .main {
            margin-left: 220px;
        }

        .topbar {
            background-color: #fff;
            padding: 14px 25px;
            border-bottom: 1px solid #ddd;
        }

        .card-tile {
            border-radius: 12px;
            border: none;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }

        .tile-icon {
            font-size: 32px;
            opacity: 0.85;
        }
    </style>
</head>

<body>

<!-- ================= SIDEBAR ================= -->
<div class="sidebar">
    <h5>HR PORTAL</h5>

    <a href="<c:url value='/employee/dashboard'/>">
        <i class="bi bi-house-door"></i> Dashboard
    </a>

    <a href="<c:url value='/employee/profile'/>">
        <i class="bi bi-person-circle"></i> My Profile
    </a>

    <a href="<c:url value='/employee/leave/apply'/>">
        <i class="bi bi-calendar-plus"></i> Apply Leave
    </a>

    <a href="<c:url value='/employee/leave/history'/>">
        <i class="bi bi-clock-history"></i> Leave History
    </a>
    
    <a href="<c:url value='/employee/mark'/>">
    	<i class="bi bi-check2-square"></i> Mark Attendance
	</a>

    <a href="<c:url value='/logout'/>" class="text-warning">
        <i class="bi bi-box-arrow-right"></i> Logout
    </a>
</div>

<!-- ================= MAIN ================= -->
<div class="main">

    <!-- ================= TOP BAR ================= -->
    <div class="topbar d-flex justify-content-between align-items-center">
        <h6 class="mb-0">Employee Dashboard</h6>
        <div class="text-muted">
            Welcome, <strong>${sessionScope.loggedInName}</strong>
        </div>
    </div>

    <!-- ================= CONTENT ================= -->
    <div class="container-fluid mt-4 px-4">

        <!-- KPI ROW -->
        <div class="row g-4">

            <div class="col-md-3">
                <div class="card card-tile p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h6>Total Leaves</h6>
                            <h3>${totalLeaves}</h3>
                        </div>
                        <i class="bi bi-calendar-event text-primary tile-icon"></i>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card card-tile p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h6>Pending Requests</h6>
                            <h3>${pendingLeaves}</h3>
                        </div>
                        <i class="bi bi-hourglass-split text-warning tile-icon"></i>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card card-tile p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h6>Approved</h6>
                            <h3>${approvedLeaves}</h3>
                        </div>
                        <i class="bi bi-check-circle-fill text-success tile-icon"></i>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card card-tile p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h6>Rejected</h6>
                            <h3>${rejectedLeaves}</h3>
                        </div>
                        <i class="bi bi-x-circle-fill text-danger tile-icon"></i>
                    </div>
                </div>
            </div>

        </div>

        <!-- QUICK ACTIONS -->
        <div class="row g-4 mt-4">

            <div class="col-md-4">
                <div class="card card-tile p-4">
                    <h5>Apply for Leave</h5>
                    <p class="text-muted">
                        Submit a new leave request for approval
                    </p>
                    <a href="<c:url value='/employee/leave/apply'/>"
                       class="btn btn-primary btn-sm">
                        Apply Leave
                    </a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card card-tile p-4">
                    <h5>Leave History</h5>
                    <p class="text-muted">
                        View status and history of your leave requests
                    </p>
                    <a href="<c:url value='/employee/leave/history'/>"
                       class="btn btn-success btn-sm">
                        View History
                    </a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card card-tile p-4">
                    <h5>My Profile</h5>
                    <p class="text-muted">
                        View your personal and employment details
                    </p>
                    <a href="<c:url value='/employee/profile'/>"
                       class="btn btn-secondary btn-sm">
                        View Profile
                    </a>
                </div>
            </div>

        </div>

    </div>
</div>

</body>
</html>
