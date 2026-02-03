package com.lms.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class EmployeeAddressDto {
	
	//@NotBlank(message = "Employee ID is mandatory")
	private String employeeId;
	
	private String addressLine1;
	private String addressLine2;
	private String city;
	private String state;
	private String pincode;
}
