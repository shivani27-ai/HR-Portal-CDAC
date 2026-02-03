<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>HR Portal | Employee Management</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
          rel="stylesheet"/>

    <style>
        body {
            background-color: #f4f6f9;
        }

        .page-title {
            font-weight: 600;
        }

        .form-card {
            border-radius: 12px;
            border: none;
            box-shadow: 0 4px 14px rgba(0,0,0,0.08);
            margin-bottom: 24px;
        }

        .form-card .card-header {
            background-color: #ffffff;
            font-weight: 600;
            font-size: 16px;
            border-bottom: 1px solid #e5e7eb;
        }

        .form-card label {
            font-size: 13px;
            font-weight: 500;
            color: #555;
        }

        .sky-blue-input {
            background-color: #e6f4ff;
        }

        .sky-blue-input:focus {
            background-color: #d0ebff;
            border-color: #0d6efd;
            box-shadow: none;
        }

        .action-bar {
            position: sticky;
            bottom: 0;
            background-color: #ffffff;
            padding: 12px;
            border-top: 1px solid #dee2e6;
            text-align: right;
        }
    </style>
</head>

<body>

<div class="container mt-4 mb-5">

    <h3 class="page-title">Employee Registration & Management</h3>
    <hr/>

    <!-- ================================================= -->
    <!-- SINGLE FORM -->
    <!-- ================================================= -->
    <form:form method="post"
               action="/admin/employee/save"
               modelAttribute="employeeForm">

        <!-- ================= PERSONAL DETAILS ================= -->
        <div class="card form-card">
            <div class="card-header text-primary">
                <i class="bi bi-person-circle me-2"></i> Personal Details
            </div>
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label>Full Name</label>
                        <form:input path="fullName" cssClass="form-control"/>
                        <form:errors path="fullName" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Gender</label>
                        <form:select path="gender" cssClass="form-select">
                            <form:option value="" label="Select"/>
                            <form:option value="MALE" label="Male"/>
                            <form:option value="FEMALE" label="Female"/>
                        </form:select>
                        <form:errors path="gender" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Date of Birth</label>
                        <form:input path="dateOfBirth" type="date" cssClass="form-control" max="<%= java.time.LocalDate.now() %>"/>
                        <form:errors path="dateOfBirth" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Email</label>
                        <form:input path="personalEmail" cssClass="form-control"/>
                        <form:errors path="personalEmail" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Mobile</label>
                        <form:input path="personalMobile" cssClass="form-control"/>
                        <form:errors path="personalMobile" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Blood Group</label>
                        <form:select path="bloodGroup" cssClass="form-select">
                            <form:option value="" label="Select"/>
                            <form:option value="A_POS" label="A+"/>
                            <form:option value="A_NEG" label="A-"/>
                            <form:option value="B_POS" label="B+"/>
                            <form:option value="B_NEG" label="B-"/>
                            <form:option value="O_POS" label="O+"/>
                            <form:option value="O_NEG" label="O-"/>
                        </form:select>
                    </div>

                    <div class="col-md-4">
                        <label>Marital Status</label>
                        <form:select path="maritalStatus" cssClass="form-select">
                            <form:option value="" label="Select"/>
                            <form:option value="SINGLE" label="Single"/>
                            <form:option value="MARRIED" label="Married"/>
                            <form:option value="DIVORCED" label="Divorced"/>
                            <form:option value="WIDOWED" label="Widowed"/>
                        </form:select>
                        <form:errors path="maritalStatus" cssClass="text-danger"/>
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= EMPLOYMENT DETAILS ================= -->
        <div class="card form-card">
            <div class="card-header text-primary">
                <i class="bi bi-briefcase-fill me-2"></i> Employment Details
            </div>
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label>Department</label>
                        <form:input path="department" cssClass="form-control"/>
                        <form:errors path="department" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Designation</label>
                        <form:input path="designation" cssClass="form-control"/>
                        <form:errors path="designation" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Manager ID</label>
                        <form:input path="managerId" cssClass="form-control"/>
                        <form:errors path="managerId" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Date of Joining</label>
                        <form:input path="dateOfJoining" type="date" cssClass="form-control" max="<%= java.time.LocalDate.now() %>"/>
                        <form:errors path="dateOfJoining" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Employment Type</label>
                        <form:select path="employmentType" cssClass="form-select">
                            <form:option value="FULLTIME" label="Full Time"/>
                            <form:option value="CONTRACT" label="Contract"/>
                        </form:select>
                    </div>

                    <div class="col-md-4">
                        <label>Work Location</label>
                        <form:input path="workLocation" cssClass="form-control"/>
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= ADDRESS ================= -->
        <div class="card form-card">
            <div class="card-header text-primary">
                <i class="bi bi-geo-alt-fill me-2"></i> Address
            </div>
            <div class="card-body">
                <div class="row g-3">

                    <div class="col-md-6">
                        <label>Address Line 1</label>
                        <form:input path="addressLine1" cssClass="form-control"/>
                    </div>

                    <div class="col-md-6">
                        <label>Address Line 2</label>
                        <form:input path="addressLine2" cssClass="form-control"/>
                    </div>

                    <div class="col-md-4">
                        <label>City</label>
                        <form:input path="city" cssClass="form-control"/>
                        <form:errors path="city" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>State</label>
                        <form:input path="state" cssClass="form-control"/>
                        <form:errors path="state" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Pincode</label>
                        <form:input path="pincode" cssClass="form-control"/>
                        <form:errors path="pincode" cssClass="text-danger"/>
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= BANK ================= -->
        <div class="card form-card">
            <div class="card-header text-primary">
                <i class="bi bi-bank2 me-2"></i> Bank & Payroll
            </div>
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label>Bank Name</label>
                        <form:input path="bankName" cssClass="form-control"/>
                        <form:errors path="bankName" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Account Number</label>
                        <form:input path="accountNumber" cssClass="form-control"/>
                        <form:errors path="accountNumber" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>IFSC Code</label>
                        <form:input path="ifscCode" cssClass="form-control"/>
                        <form:errors path="ifscCode" cssClass="text-danger"/>
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= EMERGENCY ================= -->
        <div class="card form-card">
            <div class="card-header text-primary">
                <i class="bi bi-telephone-fill me-2"></i> Emergency Contact
            </div>
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label>Name</label>
                        <form:input path="emergencyName" cssClass="form-control"/>
                        <form:errors path="emergencyName" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Relation</label>
                        <form:input path="emergencyRelation" cssClass="form-control"/>
                        <form:errors path="emergencyRelation" cssClass="text-danger"/>
                    </div>

                    <div class="col-md-4">
                        <label>Mobile</label>
                        <form:input path="emergencyMobile" cssClass="form-control"/>
                        <form:errors path="emergencyMobile" cssClass="text-danger"/>
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= LOGIN ================= -->
        <div class="card form-card">
            <div class="card-header text-primary">
                <i class="bi bi-shield-lock-fill me-2"></i> Login Credentials
            </div>
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label>Password</label>
                        <form:password path="password" cssClass="form-control"/>
                        <form:errors path="password" cssClass="text-danger"/>
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= ACTION BAR ================= -->
        <div class="action-bar">
            <button class="btn btn-success px-4">
                <i class="bi bi-save me-1"></i> Save Employee
            </button>

            <a href="<c:url value='/admin/dashboard'/>"
               class="btn btn-secondary ms-2">
                Cancel
            </a>
        </div>

    </form:form>

</div>


<c:if test="${not empty successMessage}">
<div class="modal fade show" style="display:block;" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header bg-success text-white">
        <h5 class="modal-title">Success</h5>
      </div>
      <div class="modal-body">
        <p>${successMessage}</p>
      </div>
      <div class="modal-footer">
        <a href="<c:url value='/admin/employee/new'/>"
           class="btn btn-success">OK</a>
      </div>
    </div>
  </div>
</div>
<div class="modal-backdrop fade show"></div>
</c:if>


</body>
</html>
