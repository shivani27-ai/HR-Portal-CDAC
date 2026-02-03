package com.lms.dto;

import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class EmployeeEmploymentDetailsDto {
	
	//@NotBlank(message = "Employee ID is mandatory")
	private String employeeId;
	
	@NotBlank(message = "Department is mandatory")
    private String department;
	
	@NotBlank(message = "Designation is mandatory")
    private String designation;
	
	@NotBlank(message = "Manager Id is mandatory")
    private String managerId;
	
	@NotNull(message = "Date of Joining is mandatory")
	@DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate dateOfJoining;
	
    private String employmentType;
    private String workLocation;


}
