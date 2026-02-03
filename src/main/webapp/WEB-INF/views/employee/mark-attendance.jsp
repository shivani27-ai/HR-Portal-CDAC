<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <title>Mark Attendance</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Your Existing CSS -->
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

    <a href="<c:url value='/employee/mark'/>" class="active">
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
        <h6 class="mb-0">Mark Attendance</h6>
        <div class="text-muted">
            Welcome, <strong>${sessionScope.loggedInName}</strong>
        </div>
    </div>

  

    <!-- Content -->
    <div class="container-fluid mt-4">
        <div class="row justify-content-center">
            <div class="col-md-6">

                <div class="card card-tile p-4 text-center">

                    <i class="bi bi-calendar-check fs-1 text-success mb-3"></i>

                    <h4>Today's Attendance</h4>

                   <p class="text-muted mb-4">
    						Date & Time:
    					<strong>
        					<span id="liveDateTime"></span>
    					</strong>
					</p>

                    <!-- Success / Error Message -->
                    <c:if test="${not empty message}">
                        <div class="alert alert-${msgType}">
                            ${message}
                        </div>
                    </c:if>


        <!-- Attendance Form -->
      <form method="post"
      action="<c:url value='/employee/mark'/>"
      onsubmit="document.getElementById('attendanceDate').value = new Date().toISOString();">
      
    	<input type="hidden" name="attendanceDate" id="attendanceDate" />

		    <!-- CASE 1: IN time not marked yet -->
		    <c:if test="${!inMarked}">
		        <button type="submit"
		                name="action"
		                value="IN"
		                class="btn btn-success btn-lg">
		            <i class="bi bi-box-arrow-in-right"></i> Mark In Time
		        </button>
		    </c:if>

		    <!-- CASE 2: IN marked, OUT not marked -->
		    <c:if test="${inMarked && !outMarked}">
		        <button type="submit"
		                name="action"
		                value="OUT"
		                class="btn btn-warning btn-lg">
		            <i class="bi bi-box-arrow-right"></i> Mark Out Time
		        </button>
		    </c:if>

		    <!-- CASE 3: Both IN and OUT marked -->
		    <c:if test="${inMarked && outMarked}">
		        <button type="button"
		                class="btn btn-secondary btn-lg"
		                disabled>
		            <i class="bi bi-check-circle-fill"></i> Attendance Completed
		        </button>
		    </c:if>

	</form>
	
                </div>

            </div>
        </div>
    </div>

</div>



<script>
    function updateDateTime() {
        const now = new Date();

        const options = {
            year: 'numeric',
            month: 'long',
            day: '2-digit',
            hour: '2-digit',
            minute: '2-digit',
            second: '2-digit',
            hour12: true
        };

        document.getElementById("liveDateTime").innerText =
            now.toLocaleString('en-IN', options);
    }

    // Initial call
    updateDateTime();

    // Update every second
    setInterval(updateDateTime, 1000);
</script>





</body>
</html>
