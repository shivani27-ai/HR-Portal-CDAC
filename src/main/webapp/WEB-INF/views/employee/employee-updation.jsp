<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Profile Setting</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
          
          <style>
    .sky-blue-input {
        background-color: #e6f4ff; /* sky blue */
    }

    .sky-blue-input:focus {
        background-color: #d0ebff;
        border-color: #0d6efd;
        box-shadow: none;
    }
    
    .profile-fixed-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1030;
    background: linear-gradient(90deg, #e3f2fd, #bbdefb);
	}

</style>
</head>

<body>
<div class="container mt-4">

<div class="profile-fixed-header p-3 shadow-sm">

    <div class="d-flex align-items-center justify-content-center">
        <i class="bi bi-gear-fill fs-4 text-primary me-2"></i>
        <span class="fw-semibold text-primary me-2">
            Profile Settings for employee -
        </span>
        <span class="fw-bold text-dark">
            ${sessionScope.loggedInName}
        </span>
    </div>

</div>

<div style="height: 90px;"></div>
<hr/>


<!-- ================================================= -->
<!-- PERSONAL DETAILS (Employee MASTER) -->
<!-- ================================================= -->
<form:form method="post" action="/employee/save-personal"
           modelAttribute="personal">
           
<h5 class="text-primary">Personal Details</h5>

<div class="row">

    <div class="col-md-4">
    Full Name
    <form:input path="fullName"
                cssClass="form-control bg-light"
                readonly="true"/>
   </div>

    
   <div class="col-md-4">
    Gender
    <form:input  path="gender" cssClass="form-control bg-light" readonly="true"/>
	</div>

    
   <div class="col-md-4">
    DOB
    <form:input path="dateOfBirth"
                type="date"
                cssClass="form-control bg-light"
                readonly="true"/>
	</div>
    
    
	</div>

<div class="row mt-3">
    
  <div class="col-md-4">
    Email
    <form:input path="personalEmail"
                cssClass="form-control bg-light"
                readonly="true"/>
	</div>


    
   <div class="col-md-4">
    Mobile
    <form:input path="personalMobile"
                cssClass="form-control bg-light"
                readonly="true"/>
 </div>


    
    <div class="col-md-4">
    Blood Group
    <form:select path="bloodGroup" cssClass="form-select">
        <form:option value="" label="Select"/>
        <form:option value="A_POS" label="A+"/>
        <form:option value="A_NEG" label="A-"/>
        <form:option value="B_POS" label="B+"/>
        <form:option value="B_NEG" label="B-"/>
        <form:option value="AB_POS" label="AB+"/>
        <form:option value="AB_NEG" label="AB-"/>
        <form:option value="O_POS" label="O+"/>
        <form:option value="O_NEG" label="O-"/>
    </form:select>
    <form:errors path="bloodGroup" cssClass="text-danger"/>
</div>

</div>

<div class="row mt-3">
<div class="col-md-4">
    Marital Status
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

<button class="btn btn-success mt-3">update personal details</button>
</form:form>

<hr/>

<!-- ================================================= -->
<!-- EMPLOYMENT DETAILS -->
<!-- ================================================= -->
<form:form method="post" action="/employee/save-employment"
           modelAttribute="employment">
           
        
<h5 class="text-primary">Employment Details</h5>

<div class="row">

    <div class="col-md-4">
    Department
    <form:input path="department"
                cssClass="form-control bg-light"
                readonly="true"/>
	</div>

    
    <div class="col-md-4">
        Designation
        <form:input path="designation" cssClass="form-control bg-light"
                readonly="true"/>
    </div>
    
    <div class="col-md-4">
        Manager ID
        <form:input path="managerId" cssClass="form-control bg-light"
                readonly="true"/>
    </div>
</div>

<div class="row mt-3">

    <div class="col-md-4">
        DOJ
        <form:input path="dateOfJoining" type="date" cssClass="form-control bg-light"
                readonly="true"/>
    </div>
    
    <div class="col-md-4">
        Employment Type
        <form:input path="employmentType" cssClass="form-control bg-light" readonly="true"/>
    </div>
    
    <div class="col-md-4">
        Location
        <form:input path="workLocation" cssClass="form-control"/>
        <form:errors path="workLocation" cssClass="text-danger"/>
    </div>
</div>

<button class="btn btn-success mt-3">update employment</button>
</form:form>

<hr/>

<!-- ================================================= -->
<!-- ADDRESS -->
<!-- ================================================= -->
<form:form method="post"
           action="/employee/save-address"
           modelAttribute="address">

<h5 class="text-primary">Address</h5>

<div class="row">

    <div class="col-md-6">
        Address Line 1
        <form:input path="addressLine1" cssClass="form-control"/>
    </div>
    <div class="col-md-6">
        Address Line 2
        <form:input path="addressLine2" cssClass="form-control"/>
    </div>
</div>

<div class="row mt-3">
    <div class="col-md-4">
        City
        <form:input path="city" cssClass="form-control"/>
    </div>
    <div class="col-md-4">
        State
        <form:input path="state" cssClass="form-control"/>
    </div>
    <div class="col-md-4">
        Pincode
        <form:input path="pincode" cssClass="form-control"/>
    </div>
</div>

<button class="btn btn-success mt-3">update address</button>
</form:form>

<hr/>

<!-- ================================================= -->
<!-- BANK -->
<!-- ================================================= -->
<form:form method="post" action="/employee/save-bank"
           modelAttribute="bank">
           
<h5 class="text-primary">Bank & Payroll</h5>

<div class="row">

    <div class="col-md-4">
        Bank Name
        <form:input path="bankName" cssClass="form-control bg-light" readonly="true"/>
    </div>
    
    <div class="col-md-4">
        Account No
        <form:input path="accountNumber" cssClass="form-control bg-light" readonly="true"/>
    </div>
    
    <div class="col-md-4">
        IFSC
        <form:input path="ifscCode" cssClass="form-control bg-light" readonly="true"/>
    </div>
</div>

<button class="btn btn-success mt-3">update bank details</button>
</form:form>

<hr/>

<!-- ================================================= -->
<!-- EMERGENCY -->
<!-- ================================================= -->
<form:form method="post" action="/employee/save-emergency"
           modelAttribute="emergency">
           
<h5 class="text-primary">Emergency Contact</h5>

<div class="row">

    <div class="col-md-4">
        Name
        <form:input path="emergencyName" cssClass="form-control"/>
    </div>
    <div class="col-md-4">
        Relation
        <form:input path="emergencyRelation" cssClass="form-control"/>
    </div>
    <div class="col-md-4">
        Mobile
        <form:input path="emergencyMobile" cssClass="form-control"/>
    </div>
</div>

<button class="btn btn-success mt-3">update emergency contact details</button>
</form:form>

<hr/>

</div>

<div class="position-fixed bottom-0 end-0 p-3">
    <div class="d-flex gap-2 shadow rounded-pill bg-white px-3 py-2">

        <a href="<c:url value='/employee/dashboard'/>"
           class="btn btn-outline-primary btn-sm rounded-pill d-flex align-items-center">
            <i class="bi bi-arrow-left-circle me-1"></i>
            Dashboard
        </a>

        <a href="<c:url value='/logout'/>"
           class="btn btn-danger btn-sm rounded-pill d-flex align-items-center">
            <i class="bi bi-box-arrow-right me-1"></i>
            Logout
        </a>

    </div>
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
    <a class="btn btn-success"
       href="<c:url value='/employee/profile/edit'>
             </c:url>">
        OK
    </a>
</div>
    </div>
  </div>
</div>
<div class="modal-backdrop fade show"></div>
</c:if>

<hr/>

</body>
</html>
