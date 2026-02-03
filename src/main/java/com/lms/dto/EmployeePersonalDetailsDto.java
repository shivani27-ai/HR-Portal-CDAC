package com.lms.dto;

import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class EmployeePersonalDetailsDto {
	
	//@NotBlank(message = "employeeId is mandatory")
	private String employeeId; 
	
	@NotBlank(message = "Full name is mandatory")
	private String fullName;
	
	@NotBlank(message = "Gender is mandatory")
    private String gender;
	
	@NotNull(message = "Date of birth is mandatory")
	@DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate dateOfBirth;
	
	@NotBlank(message = "Personal email is mandatory")
	@Email(message = "Invalid email format")
    private String personalEmail;
	
	@NotBlank(message = "Personal mobile is mandatory")
    private String personalMobile;
	
	@NotBlank(message = "Blood group is mandatory")
    private String bloodGroup;
	
	@NotBlank(message = "Marital status is mandatory")
    private String maritalStatus;
	
    private String createdBy; // admin name
    
    
}
