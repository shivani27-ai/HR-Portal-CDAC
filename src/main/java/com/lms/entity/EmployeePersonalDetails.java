package com.lms.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data
@ToString
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "tab_employee", schema = "test")
public class EmployeePersonalDetails {

	// auto generated- like EMP000x
	@Id
	@Column(name = "employee_id", nullable = false)
	private String employeeId; 
	
	private String fullName;
    private String gender;
    private LocalDate dateOfBirth;
    private String personalEmail;
    private String personalMobile;
    private String bloodGroup;
    private String maritalStatus;
    private String status;
    private String createdBy;
    private LocalDateTime createdDate;
	

//	// Optional relationship
//	@OneToOne(mappedBy = "employee", cascade = CascadeType.ALL, fetch = FetchType.LAZY, optional = true)
//	private EmployeeLogin employeeLogin;
	
}
