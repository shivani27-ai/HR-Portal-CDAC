package com.lms.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class EmployeeBankDetailsDto {
	
	@NotBlank(message = "Employee ID is mandatory")
	private String employeeId;
	
	private String bankName;
	private String accountNumber;
	private String ifscCode;
}
