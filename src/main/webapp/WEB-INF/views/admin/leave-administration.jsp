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
    <title>HR Portal | Leave Administration</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet"/>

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

        .card {
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            border: none;
        }

        .table th {
            font-size: 13px;
            color: #6c757d;
        }

        .badge {
            font-size: 12px;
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

    <a href="<c:url value='/admin/leave/list'/>" class="bg-dark text-white">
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
        <h6 class="mb-0">Leave Administration</h6>
    </div>

    <div class="container-fluid mt-4 px-4">

        
   <!-- FILTER PANEL -->
<div class="card p-3 mb-4">
    <form class="row g-3" method="get"
          action="<c:url value='/admin/leave/list'/>">

        <div class="col-md-3">
            <input type="text"
                   class="form-control"
                   name="keyword"
                   value="${param.keyword}"
                   placeholder="Employee ID / Name"/>
        </div>

        <div class="col-md-3">
            <select class="form-select" name="leaveType">
                <option value="">Leave Type</option>
                <option value="CASUAL" ${param.leaveType == 'CASUAL' ? 'selected' : ''}>Casual Leave</option>
                <option value="SICK" ${param.leaveType == 'SICK' ? 'selected' : ''}>Sick Leave</option>
                <option value="EARNED" ${param.leaveType == 'EARNED' ? 'selected' : ''}>Earned Leave</option>
                <option value="WFH" ${param.leaveType == 'WFH' ? 'selected' : ''}>Work From Home</option>
            </select>
        </div>

        <div class="col-md-3">
            <select class="form-select" name="status">
                <option value="">Status</option>
                <option value="PENDING" ${param.status == 'PENDING' ? 'selected' : ''}>PENDING</option>
                <option value="APPROVED" ${param.status == 'APPROVED' ? 'selected' : ''}>APPROVED</option>
                <option value="REJECTED" ${param.status == 'REJECTED' ? 'selected' : ''}>REJECTED</option>
            </select>
        </div>

        <div class="col-md-3 text-end">
            <button type="submit" class="btn btn-secondary btn-sm">
                <i class="bi bi-search"></i> Search
            </button>
        </div>

    </form>
</div>


        <!-- LEAVE REQUEST TABLE -->
        <div class="card p-3">
            <table class="table table-hover align-middle">
                <thead>
                <tr>
                    <th>Index No</th>
                    <th>Leave Id</th>
                    <th>Employee Id</th>
                    <th>Name</th>
                    <th>Leave Type</th>
                    <th>From</th>
                    <th>To</th>
                    <th>Days</th>
                    <th>Status</th>
                    <th class="text-end">Action</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="leave" items="${leaveList}" varStatus="s">
                    <tr>
                        <td>${s.index + 1}</td>
                        <td>${leave.leaveId}</td>
                        <td>${leave.employeeId}</td>
                        <td>${leave.employeeName}</td>
                        <td>${leave.leaveType}</td>
                        <td>${leave.fromDate}</td>
                        <td>${leave.toDate}</td>
                        <td>${leave.totalDays}</td>
                        <td>
                            <span class="badge
                                ${leave.status == 'PENDING' ? 'bg-warning' :
                                  leave.status == 'APPROVED' ? 'bg-success' :
                                  'bg-danger'}">
                                ${leave.status}
                            </span>
                        </td>
                        <td class="text-end">
                            <a href="<c:url value='/admin/leave/view/${leave.leaveId}'/>"
                               class="btn btn-outline-primary btn-sm">
                                View
                            </a>

                            <c:if test="${leave.status == 'PENDING'}">
                                <a href="<c:url value='/admin/leave/approve/${leave.leaveId}'/>"
                                   class="btn btn-outline-success btn-sm">
                                    Approve
                                </a>
                                <a href="<c:url value='/admin/leave/reject/${leave.leaveId}'/>"
                                   class="btn btn-outline-danger btn-sm">
                                    Reject
                                </a>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty leaveList}">
                    <tr>
                        <td colspan="8" class="text-center text-muted">
                            No leave requests available
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>

    </div>
</div>

</body>
</html>
