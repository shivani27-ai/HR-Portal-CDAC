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
    <title>HR Portal | Leave History</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        body { background-color: #f4f6f9; }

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

        .main { margin-left: 220px; }

        .topbar {
            background-color: #fff;
            padding: 14px 25px;
            border-bottom: 1px solid #ddd;
        }

        .card-box {
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            padding: 20px;
        }

        .badge-pending { background-color: #ffc107; }
        .badge-approved { background-color: #28a745; }
        .badge-rejected { background-color: #dc3545; }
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

    <a href="<c:url value='/employee/leave/history'/>" class="bg-primary text-white">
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
        <h6 class="mb-0">My Leave History</h6>
        <div class="text-muted">
            Welcome, <strong>${sessionScope.loggedInName}</strong>
        </div>
    </div>

    <!-- ================= CONTENT ================= -->
    <div class="container-fluid mt-4 px-4">

        <div class="card-box">

            <h5 class="mb-3 text-primary">
                Leave Requests
            </h5>

            <c:if test="${empty leaveList}">
                <div class="alert alert-info">
                    No leave requests found.
                </div>
            </c:if>

            <c:if test="${not empty leaveList}">
                <div class="table-responsive">
                    <table class="table table-hover align-middle">
                        <thead class="table-light">
                        <tr>
                            <th>#</th>
                            <th>Leave Type</th>
                            <th>From</th>
                            <th>To</th>
                            <th>Days</th>
                            <th>Reason</th>
                            <th>Status</th>
                            <th>Applied On</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="leave" items="${leaveList}" varStatus="s">
                            <tr>
                                <td>${s.index + 1}</td>
                                <td>${leave.leaveType}</td>
                                <td>${leave.fromDate}</td>
                                <td>${leave.toDate}</td>
                                <td>${leave.totalDays}</td>
                                <td>${leave.reason}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${leave.status == 'PENDING'}">
                                            <span class="badge badge-pending">Pending</span>
                                        </c:when>
                                        <c:when test="${leave.status == 'APPROVED'}">
                                            <span class="badge badge-approved">Approved</span>
                                        </c:when>
                                        <c:when test="${leave.status == 'REJECTED'}">
                                            <span class="badge badge-rejected">Rejected</span>
                                        </c:when>
                                    </c:choose>
                                </td>
                                <td>${leave.appliedDate}</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>

        </div>

    </div>
</div>

</body>
</html>
