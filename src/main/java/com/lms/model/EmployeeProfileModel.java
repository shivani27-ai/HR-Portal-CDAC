package com.lms.model;

import java.time.LocalDate;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data
@ToString
@NoArgsConstructor
@AllArgsConstructor
public class EmployeeProfileModel {
	
	private String employeeId= "###";
	private String fullName= "###";
    private String gender= "###";
    private LocalDate dateOfBirth = null;
    private String bloodGroup= "###";
    private String personalEmail= "###";
    private String personalMobile= "###";
    private String department= "###";
    private String designation= "###";
    private LocalDate dateOfJoining= null;
    private String employmentType= "###";
    private String managerId= "###";
    private String workLocation= "###";
    private String addressLine1= "###";
	private String addressLine2= "###";
	private String city= "###";
	private String state= "###";
	private String pincode= "###";
	private String bankName= "###";
	private String accountNumber= "###";
	private String ifscCode= "###";

}
