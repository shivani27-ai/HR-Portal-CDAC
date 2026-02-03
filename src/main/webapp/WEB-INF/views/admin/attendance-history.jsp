<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html>
<head>
    <title>HR Portal | Attendance History</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet"/>

    <!-- SAME ADMIN DASHBOARD CSS -->
    <style>
        body {
            background-color: #f4f6f9;
            font-family: "Segoe UI", Arial, sans-serif;
        }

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

        .main {
            margin-left: 240px;
            min-height: 100vh;
        }

        .topbar {
            background-color: #ffffff;
            padding: 14px 25px;
            border-bottom: 1px solid #dee2e6;
        }

        .table th {
            font-size: 13px;
            color: #6c757d;
        }
    </style>
</head>

<body>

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

    <a href="<c:url value='/admin/config'/>">
        <i class="bi bi-gear"></i> System Configuration
    </a>

    <a href="<c:url value='/logout'/>" class="text-danger">
        <i class="bi bi-box-arrow-right"></i> Logout
    </a>
</div>

<!-- ================= MAIN ================= -->
<div class="main">

    <!-- TOP BAR -->
    <div class="topbar d-flex justify-content-between align-items-center">
        <h6 class="mb-0">Attendance History</h6>
        <div class="text-muted">
            Logged in as <strong>${sessionScope.loggedInName}</strong>
        </div>
    </div>

    <!-- ================= CONTENT ================= -->
    <div class="container-fluid mt-4">

        <!-- Header row -->
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="mb-0">
                <i class="bi bi-calendar-check"></i> Employee Attendance History
            </h5>

            <div>
                <a href="<c:url value='/admin/dashboard'/>"
                   class="btn btn-outline-secondary btn-sm me-2">
                    <i class="bi bi-arrow-left"></i> Back to Dashboard
                </a>

                <button class="btn btn-primary btn-sm"
                        data-bs-toggle="modal"
                        data-bs-target="#empSearchModal">
                    <i class="bi bi-search"></i> Search by Employee ID
                </button>
            </div>
        </div>

        <!-- Message -->
        <c:if test="${not empty message}">
            <div class="alert alert-${msgType}">
                ${message}
            </div>
        </c:if>

        <!-- Attendance Table -->
        <div class="card shadow-sm">
            <div class="card-body">

                <c:choose>
                    <c:when test="${empty attendanceList}">
                        <p class="text-muted text-center mb-0">
                            No attendance records found.
                        </p>
                    </c:when>

                    <c:otherwise>
                        <table class="table table-bordered table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>#</th>
                                    <th>Date</th>
                                    <th>Marked In</th>
                                    <th>Marked Out</th>
                                    <th>Duration</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="att" items="${attendanceList}" varStatus="i">
                                    <tr>
                                        <td>${i.index + 1}</td>
                                        <td>${att.attendanceDate}</td>
                                        <td>${att.inTime}</td>
                                        <td>${att.outTime}</td>
                                        <td>${att.duration}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>

            </div>
        </div>
    </div>
</div>

<!-- ================= MODAL ================= -->
<div class="modal fade" id="empSearchModal" tabindex="-1">
    <div class="modal-dialog modal-sm modal-dialog-centered">
        <div class="modal-content">

            <form method="get" action="<c:url value='/admin/attendance/history'/>">

                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-person-badge"></i> Enter Employee ID
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <input type="text"
                           name="employeeId"
                           class="form-control"
                           placeholder="Employee ID"
                           required />
                </div>

                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary w-100">
                        <i class="bi bi-search"></i> Fetch Attendance
                    </button>
                </div>

            </form>

        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
