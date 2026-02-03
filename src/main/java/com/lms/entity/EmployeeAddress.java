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
@Table(name = "tab_address", schema = "test")
public class EmployeeAddress {

	@Id
    @Column(name = "employee_id")
    private String employeeId; 
	private String addressLine1;
	private String addressLine2;
	private String city;
	private String state;
	private String pincode;

	@OneToOne(optional = false)
    @MapsId
    @JoinColumn(name = "employee_id")
    private EmployeePersonalDetails employee;
}
