package com.lms.entity;

import java.time.LocalDate;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.MapsId;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data
@ToString
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "tab_employment", schema = "test")
public class EmployeeEmploymentDetails {

	@Id
	@Column(name = "employee_id")
	private String employeeId;
	
	private String department;
    private String designation;
    private String managerId;
    private LocalDate dateOfJoining;
    private String employmentType;
    private String workLocation;

	@OneToOne(optional = false)
	@MapsId
	@JoinColumn(name = "employee_id")
	private EmployeePersonalDetails employee;

}
