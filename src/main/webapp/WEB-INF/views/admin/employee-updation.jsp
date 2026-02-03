<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Management</title>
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
</style>
</head>

<body>
<div class="container mt-4">

<h3>Update Employee Details</h3>

<hr/>

<!-- ================================================= -->
<!-- PERSONAL DETAILS (Employee MASTER) -->
<!-- ================================================= -->
<form:form method="post" action="/admin/employee/save-personal"
           modelAttribute="personal">
           
             <!-- REQUIRED: carry employeeId -->
    <input type="hidden" name="employeeId" value="${employeeId}" />

<h5 class="text-primary">Personal Details</h5>

<div class="row">

    <div class="col-md-4">
    Full Name
    <form:input path="fullName" cssClass="form-control"/>
    <form:errors path="fullName" cssClass="text-danger"/>
	</div>

    
   <div class="col-md-4">
    Gender
    <form:select path="gender" cssClass="form-select">
        <form:option value="" label="Select"/>
        <form:option value="MALE" label="Male"/>
        <form:option value="FEMALE" label="Female"/>
    </form:select>
    <form:errors path="gender" cssClass="text-danger"/>
	</div>

    
   <div class="col-md-4">
    DOB
    <form:input path="dateOfBirth" type="date" cssClass="form-control"/>
    <form:errors path="dateOfBirth" cssClass="text-danger"/>
	</div>
    
    
	</div>

<div class="row mt-3">
    
    <div class="col-md-4">
    Email
    <form:input path="personalEmail" cssClass="form-control"/>
    <form:errors path="personalEmail" cssClass="text-danger"/>
	</div>

    
    <div class="col-md-4">
    Mobile
    <form:input path="personalMobile" cssClass="form-control"/>
    <form:errors path="personalMobile" cssClass="text-danger"/>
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
<form:form method="post" action="/admin/employee/save-employment"
           modelAttribute="employment">
           
           <!-- REQUIRED: carry employeeId -->
    <input type="hidden" name="employeeId" value="${employeeId}" />
           
        
<h5 class="text-primary">Employment Details</h5>

<div class="row">

    <div class="col-md-4">
        Department
        <form:input path="department" cssClass="form-control"/>
        <form:errors path="department" cssClass="text-danger"/>
    </div>
    <div class="col-md-4">
        Designation
        <form:input path="designation" cssClass="form-control"/>
        <form:errors path="designation" cssClass="text-danger"/>
    </div>
    <div class="col-md-4">
        Manager ID
        <form:input path="managerId" cssClass="form-control"/>
        <form:errors path="managerId" cssClass="text-danger"/>
    </div>
</div>

<div class="row mt-3">
    <div class="col-md-4">
        DOJ
        <form:input path="dateOfJoining" type="date" cssClass="form-control"/>
        <form:errors path="dateOfJoining" cssClass="text-danger"/>
    </div>
    <div class="col-md-4">
        Employment Type
        <form:select path="employmentType" cssClass="form-select">
            <form:option value="FULLTIME" label="Full Time"/>
            <form:option value="CONTRACT" label="Contract"/>
        </form:select>
        <form:errors path="employmentType" cssClass="text-danger"/>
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
           action="/admin/employee/save-address"
           modelAttribute="address">
           
           <!-- REQUIRED: carry employeeId -->
    <input type="hidden" name="employeeId" value="${employeeId}" />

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
<form:form method="post" action="/admin/employee/save-bank"
           modelAttribute="bank">
           
           <!-- REQUIRED: carry employeeId -->
    <input type="hidden" name="employeeId" value="${employeeId}" />

<h5 class="text-primary">Bank & Payroll</h5>

<div class="row">

    <div class="col-md-4">
        Bank Name
        <form:input path="bankName" cssClass="form-control"/>
    </div>
    <div class="col-md-4">
        Account No
        <form:input path="accountNumber" cssClass="form-control"/>
    </div>
    <div class="col-md-4">
        IFSC
        <form:input path="ifscCode" cssClass="form-control"/>
    </div>
</div>

<button class="btn btn-success mt-3">update bank details</button>
</form:form>

<hr/>

<!-- ================================================= -->
<!-- EMERGENCY -->
<!-- ================================================= -->
<form:form method="post" action="/admin/employee/save-emergency"
           modelAttribute="emergency">
           
           <!-- REQUIRED: carry employeeId -->
    <input type="hidden" name="employeeId" value="${employeeId}" />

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

<!-- ================================================= -->
<!-- LOGIN -->
<!-- ================================================= -->
<form:form method="post" action="/admin/employee/save-login"
           modelAttribute="employeeCredential">
           
           <!-- REQUIRED: carry employeeId -->
    <input type="hidden" name="employeeId" value="${employeeId}" />

<h5 class="text-primary">Login Credentials</h5>

<div class="row">
    <div class="col-md-4">
        Password
        <form:password path="password" cssClass="form-control"/>
        <form:errors path="password" cssClass="text-danger"/>
    </div>
</div>

<button class="btn btn-success mt-3">update credentials</button>
</form:form>

</div>

<div class="position-fixed bottom-0 end-0 p-3">
    <a href="<c:url value='/admin/dashboard'/>"
       class="btn btn-secondary me-2">
        Back to Admin Dashboard
    </a>

    <a href="<c:url value='/logout'/>"
       class="btn btn-danger">
        Logout
    </a>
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
       href="<c:url value='/admin/employee/update'>
                <c:param name='employeeId' value='${employeeId}'/>
             </c:url>">
        OK
    </a>
</div>
    </div>
  </div>
</div>
<div class="modal-backdrop fade show"></div>
</c:if>


</body>
</html>
