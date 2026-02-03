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
    <title>HR Portal | Administration</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <!-- Icons -->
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
        <h6 class="mb-0">Administration Dashboard</h6>
        <div class="text-muted">
            Logged in as <strong>${sessionScope.loggedInName}</strong>
        </div>
    </div>

    <div class="container-fluid mt-4 px-4">
    
    <c:if test="${not empty errorMessage}">
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <i class="bi bi-exclamation-triangle-fill me-2"></i>
        ${errorMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
	</c:if>

        <!-- KPI ROW -->
        <div class="row g-4">

            <div class="col-md-3">
                <div class="card card-kpi p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <small>Total Workforce</small>
                            <h4>${listOfEmployees}</h4>
                        </div>
                        <i class="bi bi-people-fill text-primary kpi-icon"></i>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card card-kpi p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <small>Active Employees</small>
                            <h4>${listOfEmployees}</h4>
                        </div>
                        <i class="bi bi-person-check-fill text-success kpi-icon"></i>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card card-kpi p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <small>Pending Leave Requests</small>
                            <h4>${pendingLeaveList}</h4>
                        </div>
                        <i class="bi bi-hourglass-split text-warning kpi-icon"></i>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card card-kpi p-3">
                    <div class="d-flex justify-content-between">
                        <div>
                            <small>Today's Leave Request</small>
                            <h4>${employeeOnLeaveList}</h4>
                        </div>
                        <i class="bi bi-calendar-event text-danger kpi-icon"></i>
                    </div>
                </div>
            </div>

        </div>

        <!-- WORK QUEUE -->
        <div class="row g-4 mt-4">

            <!-- ACTIONS -->
            <div class="col-md-4">
                <div class="card card-kpi p-4">
                    <h6>Administrative Actions</h6>
                    <ul class="list-unstyled mt-3">
                        <li class="mb-2">
                            <a href="<c:url value='/admin/employee/list'/>" class="text-decoration-none">
                                <i class="bi bi-people"></i> View Employee Directory
                            </a>
                        </li>
                       <li class="mb-2">
    						<a href="<c:url value='/admin/attendance/history'/>"
  								class="text-decoration-none">
        					<i class="bi bi-calendar-check"></i> Attendance History
							</a>
						</li>
                        <li class="mb-2">
                            <a href="<c:url value='/admin/employee/new'/>" class="text-decoration-none">
                                <i class="bi bi-person-plus"></i> Register New Employee
                            </a>
                        </li>
                        <li class="mb-2">
                            <a href="javascript:void(0)" class="text-decoration-none" onclick="openEmployeeIdModal()">
   								 <i class="bi bi-pencil-square"></i> Update Employee Details
							</a>
                        </li>
                        <li>
                            <a href="<c:url value='/admin/leave/list'/>" class="text-decoration-none">
                                <i class="bi bi-calendar-check"></i> Process Leave Requests
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

            <!-- APPROVAL QUEUE -->
            <div class="col-md-8">
                <div class="card card-kpi p-4">
                    <h6>Leave Approval Queue</h6>

                    <table class="table table-sm mt-3">
    <thead>
    <tr>
        <th>Index No</th>
        <th>Employee ID</th>
        <th>Leave Type</th>
        <th>Duration</th>
        <th>Status</th>
    </tr>
    </thead>

    <tbody>
    <c:forEach var="leave" items="${approvalQueueList}" varStatus="s">
        <tr>
            <td>${s.index + 1}</td>
            <td>${leave.employeeId}</td>
            <td>${leave.leaveType}</td>
            <td>${leave.totalDays} Days</td>
            <td>
                <c:choose>
                    <c:when test="${leave.status == 'PENDING'}">
                        <span class="badge bg-warning">Pending</span>
                    </c:when>
                    <c:when test="${leave.status == 'APPROVED'}">
                        <span class="badge bg-success">Approved</span>
                    </c:when>
                    <c:when test="${leave.status == 'REJECTED'}">
                        <span class="badge bg-danger">Rejected</span>
                    </c:when>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
    
       <c:if test="${empty approvalQueueList}">
                    <tr>
                        <td colspan="8" class="text-center text-muted">
                            No pending leave requests to approve 
                        </td>
                    </tr>
                </c:if>
                
    </tbody>
</table>

                </div>
            </div>

        </div>

    </div>
</div>

<!-- ================= EMPLOYEE ID MODAL ================= -->
<div class="modal fade" id="employeeIdModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title">Update Employee Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <label class="form-label">Enter Employee ID</label>
                <input type="text"
                       id="employeeIdInput"
                       class="form-control"
                       placeholder="EMP0001">
                <small class="text-muted">
                    Please enter a valid Employee ID
                </small>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-secondary"
                        data-bs-dismiss="modal">
                    Cancel
                </button>
                <button type="button" class="btn btn-primary"
                        onclick="submitEmployeeId()">
                    OK
                </button>
            </div>

        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    function openEmployeeIdModal() {
        const modal = new bootstrap.Modal(
            document.getElementById('employeeIdModal')
        );
        modal.show();
    }

    function submitEmployeeId() {
        const empId = document.getElementById("employeeIdInput").value.trim();

        if (empId === "") {
            alert("Employee ID is required");
            return;
        }

        // Redirect to update page with employeeId
        window.location.href =
            "<c:url value='/admin/employee/update'/>?employeeId=" + encodeURIComponent(empId);
    }
</script>


</body>
</html>
