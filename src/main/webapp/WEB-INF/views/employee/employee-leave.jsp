<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>

<c:url var="saveLeaveUrl" value="/employee/leave/save"/>

<!DOCTYPE html>
<html>
<head>
    <title>HR Portal | Apply Leave</title>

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

        .form-card {
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            padding: 25px;
            background-color: #fff;
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h5>HR PORTAL</h5>

    <a href="<c:url value='/employee/dashboard'/>">
        <i class="bi bi-house-door"></i> Dashboard
    </a>

    <a href="<c:url value='/employee/profile'/>">
        <i class="bi bi-person-circle"></i> My Profile
    </a>

    <a href="<c:url value='/employee/leave/apply'/>" class="bg-primary text-white">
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

<!-- MAIN -->
<div class="main">

    <!-- TOP BAR -->
    <div class="topbar d-flex justify-content-between align-items-center">
        <h6 class="mb-0">Apply Leave</h6>
        <div class="text-muted">
            Welcome, <strong>${sessionScope.loggedInName}</strong>
        </div>
    </div>

    <!-- FORM -->
    <div class="container-fluid mt-4 px-4">
        <div class="row justify-content-center">
            <div class="col-md-8">

                <div class="form-card">
                    <h5 class="mb-4 text-primary">Leave Application Form</h5>

                    <form:form method="post"
                               action="${saveLeaveUrl}"
                               modelAttribute="leaveRequest"
                               onsubmit="return validateDates();">

                        <!-- Employee ID from session -->
                        <form:hidden path="employeeId"
                                     value="${sessionScope.employeeId}" />

                        <div class="mb-3">
                            <label class="form-label">Leave Type</label>
                            <form:select path="leaveType" cssClass="form-select" required="true">
                                <form:option value="" label="-- Select Leave Type --"/>
                                <form:option value="CASUAL" label="Casual Leave"/>
                                <form:option value="SICK" label="Sick Leave"/>
                                <form:option value="EARNED" label="Earned Leave"/>
                                <form:option value="OTHER" label="Other"/>
                            </form:select>
                        </div>
                        
                        
                        

								    <div class="row g-3 mb-3">
								    <div class="col-md-6">
								        <label class="form-label">From Date</label>
								        <form:input path="fromDate"
								                    type="date"
								                    cssClass="form-control"
								                    id="fromDate"
								                    required="true"/>
								    </div>
								
								    <div class="col-md-6">
								        <label class="form-label">To Date</label>
								        <form:input path="toDate"
								                    type="date"
								                    cssClass="form-control"
								                    id="toDate"
								                    required="true"/>
								    </div>
									</div>

									<!-- DATE ERROR MESSAGE -->
									<div class="mb-3">
									    <span id="dateError" class="text-danger" style="display:none;">
									        From Date cannot be greater than To Date
									    </span>
									</div>
                        
                        
                        

                        <div class="mb-3">
                            <label class="form-label">Reason</label>
                            <form:textarea path="reason"
                                           cssClass="form-control"
                                           rows="3"
                                           required="true"
                                           placeholder="Enter reason for leave"/>
                        </div>

                        <div class="text-end">
                            <button type="submit" class="btn btn-primary">
                                Submit Leave
                            </button>
                        </div>

                    </form:form>

                </div>

            </div>
        </div>
    </div>
</div>


<script>
    function validateDates() {
        const fromDate = document.getElementById("fromDate").value;
        const toDate = document.getElementById("toDate").value;
        const errorSpan = document.getElementById("dateError");

        if (fromDate && toDate && fromDate > toDate) {
            errorSpan.style.display = "block";
            return false;
        } else {
            errorSpan.style.display = "none";
            return true;
        }
    }

    // Validate when dates change
    document.getElementById("fromDate").addEventListener("change", validateDates);
    document.getElementById("toDate").addEventListener("change", validateDates);
</script>


</body>
</html>
