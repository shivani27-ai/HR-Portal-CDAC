package com.lms.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class EmployeeEmergencyContactDto {
	
	//@NotBlank(message = "Employee ID is mandatory")
	private String employeeId; 
	
	private String emergencyName;
	private String emergencyRelation;
	private String emergencyMobile; 
}
