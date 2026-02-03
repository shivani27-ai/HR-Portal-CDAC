package com.lms.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class EmployeeCredentialsDto {
	
	@NotBlank(message = "Employee ID is mandatory")
	private String employeeId; 
	
	@NotBlank(message = "Password is mandatory")
    private String password;

}
