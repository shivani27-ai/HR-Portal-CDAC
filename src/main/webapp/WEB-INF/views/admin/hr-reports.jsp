<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>HR Portal | Reports</title>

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

        <a href="<c:url value='/admin/reports'/>" class="active">
            <i class="bi bi-bar-chart-line"></i> HR Reports
        </a>

        <a href="<c:url value='/admin/config'/>">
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
        <h6 class="mb-0">HR Reports</h6>
        <div class="text-muted">
            Logged in as <strong>${sessionScope.loggedInName}</strong>
        </div>
    </div>

        <div class="container-fluid mt-4 px-4">
        
            <!-- HEADER -->
            <div class="d-flex justify-content-between align-items-center mb-4">
    			<div>
        			<h5 class="mb-0">HR Analytics & Reports</h5>
        			<small class="text-muted">Workforce insights and operational metrics</small>
    			</div>
    				<a href="<c:url value='/admin/dashboard'/>" class="btn btn-sm btn-outline-secondary">
        			<i class="bi bi-arrow-left"></i> Back to Dashboard
    				</a>
			</div>

            <!-- ================= MAIN CONTENT ================= -->
<div class="main">

    <div class="container-fluid mt-4 px-4">

        <!-- ================= KPI CARDS ================= -->
        <div class="row g-4 mb-4">

            <div class="col-md-4">
                <div class="card card-kpi p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h6 class="text-muted">Total Employees</h6>
                            <h4>${totalEmployees}</h4>
                        </div>
                        <i class="bi bi-people-fill kpi-icon text-primary"></i>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card card-kpi p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h6 class="text-muted">Active Employees</h6>
                            <h4>${activeEmployees}</h4>
                        </div>
                        <i class="bi bi-person-check-fill kpi-icon text-success"></i>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card card-kpi p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <h6 class="text-muted">On Leave Today</h6>
                            <h4>${onLeaveToday}</h4>
                        </div>
                        <i class="bi bi-calendar-x-fill kpi-icon text-warning"></i>
                    </div>
                </div>
            </div>

        </div>

        <!-- ================= DEPARTMENT REPORT ================= -->
        <div class="card mb-4">
            <div class="card-header fw-semibold">
                <i class="bi bi-diagram-3"></i> Department-wise Headcount
            </div>

            <div class="table-responsive">
                <table class="table table-striped table-hover mb-0">
                    <thead>
                        <tr>
                            <th>Department</th>
                            <th>Total Employees</th>
                            <th>Active</th>
                            <th>Inactive</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${deptReportList}" var="d">
                            <tr>
                                <td>${d.departmentName}</td>
                                <td>${d.totalCount}</td>
                                <td class="text-success">${d.activeCount}</td>
                                <td class="text-danger">${d.inactiveCount}</td>
                            </tr>
                        </c:forEach>
                        
                        <c:if test="${empty deptReportList}">
                        <tr>
                            <td colspan="4" class="text-center text-muted">
                                No department-wise head count found
                            </td>
                        </tr>
                    </c:if>
                    
                    </tbody>
                </table>
            </div>
        </div>

        <!-- ================= LEAVE REPORT ================= -->
        <div class="card mb-4">
            <div class="card-header fw-semibold">
                <i class="bi bi-calendar-check"></i> Leave Summary
            </div>

            <div class="table-responsive">
                <table class="table table-bordered mb-0">
                    <thead>
                        <tr>
                            <th>Leave Type</th>
                            <th>Pending</th>
                            <th>Approved</th>
                            <th>Rejected</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${leaveReportList}" var="l">
                            <tr>
                                <td>${l.leaveType}</td>
                                <td>${l.pendingCount}</td>
                                <td class="text-success">${l.approvedCount}</td>
                                <td class="text-danger">${l.rejectedCount}</td>
                            </tr>
                        </c:forEach>
                        
                        <c:if test="${empty leaveReportList}">
                        <tr>
                            <td colspan="4" class="text-center text-muted">
                                No leave-type summary found
                            </td>
                        </tr>
                    </c:if>
                    
                    </tbody>
                </table>
            </div>
        </div>


        <!-- ================= ATTENDANCE SUMMARY & EXCEPTIONS ================= -->
	<div class="card mb-4">
    	<div class="card-header fw-semibold d-flex justify-content-between align-items-center">
        	<span>
            <i class="bi bi-clock-history"></i> Attendance Summary & Exceptions
        	</span>
        	<a href="<c:url value='/admin/attendance/history'/>"
           	class="btn btn-sm btn-outline-primary">
            View Full Attendance
        </a>
    </div>

    <div class="card-body">

        <!-- SUMMARY COUNTS -->
        <!--<div class="row text-center mb-4">

            <div class="col-md-3">
                <h5 class="mb-0 text-success">${presentCount}</h5>
                <small class="text-muted">Present Today</small>
            </div>

            <div class="col-md-3">
                <h5 class="mb-0 text-danger">${absentCount}</h5>
                <small class="text-muted">Absent</small>
            </div>

            <div class="col-md-3">
                <h5 class="mb-0 text-warning">${onLeaveCount}</h5>
                <small class="text-muted">On Leave</small>
            </div>

            <div class="col-md-3">
                <h5 class="mb-0 text-secondary">${lateCount}</h5>
                <small class="text-muted">Late Arrivals</small>
            </div>

        </div>-->

        <!-- EXCEPTION TABLE -->
        <h6 class="fw-semibold mb-3">
            Attendance Exceptions (Last 7 Days)
        </h6>

        <div class="table-responsive">
            <table class="table table-sm table-hover mb-0">
                <thead>
                    <tr>
                        <th>Employee ID</th>
                        <th>Name</th>
                        <th>Date</th>
                        <th>Issue</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${attendanceExceptionList}" var="e">
                        <tr>
                            <td>${e.empId}</td>
                            <td>${e.empName}</td>
                            <td>${e.attDate}</td>
                            <td>
                                <span class="badge bg-danger">
                                    ${e.issue}
                                </span>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty attendanceExceptionList}">
                        <tr>
                            <td colspan="4" class="text-center text-muted">
                                No attendance exceptions found
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>

    </div>
</div>

        <div class="alert alert-info">
            These reports are system-generated and refreshed daily.
        </div>

    </div>
</div>
        </div>

    </div>

</div>

</body>
</html>
