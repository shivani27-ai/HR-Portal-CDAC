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
    <title>HR Portal | My Profile</title>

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

        .sidebar h5 { padding: 18px; border-bottom: 1px solid #34495e; }

        .sidebar a {
            color: #dcdde1;
            padding: 12px 18px;
            display: block;
            text-decoration: none;
        }

        .sidebar a:hover { background-color: #34495e; color: #fff; }

        .main { margin-left: 220px; }

        .topbar {
            background-color: #fff;
            padding: 14px 25px;
            border-bottom: 1px solid #ddd;
        }

        .profile-card {
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            padding: 25px;
            background-color: #fff;
        }

        .profile-title { font-size: 24px; font-weight: 600; margin-bottom: 20px; }
        .profile-row label { font-weight: 500; color: #555; }
    </style>
</head>

<body>

<!-- ================= SIDEBAR ================= -->
<div class="sidebar">
    <h5>HR PORTAL</h5>

    <a href="<c:url value='/employee/dashboard'/>">
        <i class="bi bi-house-door"></i> Dashboard
    </a>

    <a href="<c:url value='/employee/profile'/>" class="bg-primary text-white">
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
        <h6 class="mb-0">My Profile</h6>
        <div class="text-muted">
            Welcome, <strong>${sessionScope.loggedInName}</strong>
        </div>
    </div>

    <!-- ================= PROFILE CONTENT ================= -->
    <div class="container-fluid mt-4 px-4">

        <div class="row justify-content-center">
            <div class="col-md-8">

                <div class="profile-card">

                    <div class="profile-title">Employee Information</div>

                    <!-- PERSONAL DETAILS -->
                    <div class="mb-4">
                        <h6 class="text-primary">Personal Details</h6>
                        <div class="row profile-row mt-2">
                            <div class="col-md-6 mb-2">
                                <label>Full Name:</label>
                                <div>${employee.fullName}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Gender:</label>
                                <div>${employee.gender}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Date of Birth:</label>
                                <div>${employee.dateOfBirth}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Blood Group:</label>
                                <div>${employee.bloodGroup}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Mobile:</label>
                                <div>${employee.personalMobile}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Email:</label>
                                <div>${employee.personalEmail}</div>
                            </div>
                        </div>
                    </div>

                    <!-- EMPLOYMENT DETAILS -->
                    <div class="mb-4">
                        <h6 class="text-primary">Employment Details</h6>
                        <div class="row profile-row mt-2">
                            <div class="col-md-6 mb-2">
                                <label>Employee ID:</label>
                                <div>${employee.employeeId}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Department:</label>
                                <div>${employee.department}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Designation:</label>
                                <div>${employee.designation}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Date of Joining:</label>
                                <div>${employee.dateOfJoining}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Employment Type:</label>
                                <div>${employee.employmentType}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Manager ID:</label>
                                <div>${employee.managerId}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Work Location:</label>
                                <div>${employee.workLocation}</div>
                            </div>
                        </div>
                    </div>

                    <!-- ADDRESS -->
                    <div class="mb-4">
                        <h6 class="text-primary">Address</h6>
                        <div class="row profile-row mt-2">
                            <div class="col-md-6 mb-2">
                                <label>Address Line 1:</label>
                                <div>${employee.addressLine1}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Address Line 2:</label>
                                <div>${employee.addressLine2}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>City:</label>
                                <div>${employee.city}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>State:</label>
                                <div>${employee.state}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Pincode:</label>
                                <div>${employee.pincode}</div>
                            </div>
                        </div>
                    </div>

                    <!-- BANK -->
                    <div class="mb-4">
                        <h6 class="text-primary">Bank & Payroll</h6>
                        <div class="row profile-row mt-2">
                            <div class="col-md-6 mb-2">
                                <label>Bank Name:</label>
                                <div>${employee.bankName}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>Account Number:</label>
                                <div>${employee.accountNumber}</div>
                            </div>
                            <div class="col-md-6 mb-2">
                                <label>IFSC:</label>
                                <div>${employee.ifscCode}</div>
                            </div>
                        </div>
                    </div>

                    <div class="text-end mt-3">
                        <a href="<c:url value='/employee/profile/edit'/>" class="btn btn-primary btn-sm">
                            Edit Profile
                        </a>
                    </div>

                </div>

            </div>
        </div>

    </div>
</div>

</body>
</html>
