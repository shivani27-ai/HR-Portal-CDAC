package com.lms.entity;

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
@Table(name = "tab_bank", schema = "test")
public class EmployeeBankDetails {

	@Id
	@Column(name = "employee_id")
	private String employeeId;
	
	private String bankName;
	private String accountNumber;
	private String ifscCode;

	@OneToOne(optional = false)
	@MapsId
	@JoinColumn(name = "employee_id")
	private EmployeePersonalDetails employee;
}
