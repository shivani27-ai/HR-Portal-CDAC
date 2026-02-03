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
    <title>HR Portal | Employee Directory</title>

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

    <a href="<c:url value='/logout'/>" class="text-danger" class="bg-dark text-white">
        <i class="bi bi-box-arrow-right"></i> Logout
    </a>
</div>

<!-- ================= MAIN ================= -->
<div class="main">

    <!-- TOP BAR -->
    <div class="topbar d-flex justify-content-between align-items-center">
        <h6 class="mb-0">Employee Directory</h6>
        <a href="<c:url value='/admin/employee/new'/>" class="btn btn-primary btn-sm">
            <i class="bi bi-person-plus"></i> Register Employee
        </a>
    </div>

    <div class="container-fluid mt-4 px-4">

       <!---------------------------------- FILTER BAR -- ---------------------------------->
	<div class="card p-3 mb-4">
    <form class="row g-3" method="get" action="${pageContext.request.contextPath}/admin/employee/list">

        <div class="col-md-3">
            <input type="text"
                   class="form-control"
                   name="keyword"
                   value="${param.keyword}"
                   placeholder="Employee ID / Name"/>
        </div>

        <div class="col-md-3">
            <select class="form-select" name="department">
                <option value="">Department</option>
                <option value="HR" ${param.department == 'HR' ? 'selected' : ''}>HR</option>
                <option value="IT" ${param.department == 'IT' ? 'selected' : ''}>IT</option>
                <option value="Finance" ${param.department == 'Finance' ? 'selected' : ''}>Finance</option>
                <option value="Operations" ${param.department == 'Operations' ? 'selected' : ''}>Operations</option>
            </select>
        </div>

        <div class="col-md-3">
            <select class="form-select" name="status">
                <option value="">Status</option>
                <option value="ACTIVE" ${param.status == 'ACTIVE' ? 'selected' : ''}>Active</option>
                <option value="INACTIVE" ${param.status == 'INACTIVE' ? 'selected' : ''}>Inactive</option>
            </select>
        </div>

        <div class="col-md-3 text-end">
            <button type="submit" class="btn btn-secondary btn-sm">
                <i class="bi bi-search"></i> Search
            </button>
        </div>

    </form>
	</div>

        
        

        <!-- EMPLOYEE TABLE -->
        <div class="card p-3">
            <table class="table table-hover align-middle">
                <thead>
                <tr>
                    <th>Employee ID</th>
                    <th>Name</th>
                    <th>Department</th>
                    <th>Designation</th>
                    <th>Status</th>
                    <th class="text-end">Action</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="emp" items="${employeeList}">
                    <tr>
                        <td>${emp.employeeId}</td>
                        <td>${emp.fullName}</td>
                        <td>${emp.department}</td>
                        <td>${emp.designation}</td>
                        <td>${emp.status}</td>
                        <td class="text-end">
                            <a href="<c:url value='/admin/employee/view/${emp.employeeId}'/>"
                               class="btn btn-outline-primary btn-sm">
                                View
                            </a>
                            <a href="<c:url value='/admin/employee/edit/${emp.employeeId}'/>"
                               class="btn btn-outline-secondary btn-sm">
                                Edit
                            </a>
                            <a href="<c:url value='/admin/employee/delete/${emp.employeeId}'/>"
                               class="btn btn-outline-secondary btn-sm">
                                Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty employeeList}">
                    <tr>
                        <td colspan="6" class="text-center text-muted">
                            No employee records found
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
