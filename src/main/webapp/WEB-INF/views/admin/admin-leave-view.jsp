<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Leave Request</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <h6 class="mb-0">Leave Request Details</h6>
        </div>

        <div class="card-body">

            <table class="table table-bordered">
                <tr>
                    <th>Leave ID</th>
                    <td>${leave.leaveId}</td>
                </tr>
                <tr>
                    <th>Employee ID</th>
                    <td>${leave.employeeId}</td>
                </tr>
                <tr>
                    <th>Leave Type</th>
                    <td>${leave.leaveType}</td>
                </tr>
                <tr>
                    <th>From Date</th>
                    <td>${leave.fromDate}</td>
                </tr>
                <tr>
                    <th>To Date</th>
                    <td>${leave.toDate}</td>
                </tr>
                <tr>
                    <th>AppliedDate</th>
                    <td>${leave.appliedDate}</td>
                </tr>
                <tr>
                    <th>Total Days</th>
                    <td>${leave.totalDays}</td>
                </tr>
                <tr>
                    <th>Status</th>
                    <td>
                        <span class="badge
                            ${leave.status == 'PENDING' ? 'bg-warning' :
                              leave.status == 'APPROVED' ? 'bg-success' : 'bg-danger'}">
                            ${leave.status}
                        </span>
                    </td>
                </tr>
                <tr>
                    <th>Reason</th>
                    <td>${leave.reason}</td>
                </tr>
            </table>

            <a href="<c:url value='/admin/leave/list'/>"
               class="btn btn-secondary">
                Back to Leave List
            </a>
        </div>
    </div>

</div>

</body>
</html>
