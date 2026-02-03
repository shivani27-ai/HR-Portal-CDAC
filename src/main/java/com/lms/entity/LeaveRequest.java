package com.lms.entity;

import java.time.LocalDate;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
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
@Table(name = "tab_leave", schema = "test")
public class LeaveRequest {

	// auto generated- like LEV000x
	@Id
	@Column(name = "leave_id", nullable = false)
	private String leaveId;

	@Column(name = "employee_id", nullable = false)
	private String employeeId;

	@Column(name = "leave_type", nullable = false)
	private String leaveType;

	@Column(name = "from_date", nullable = false)
	private LocalDate fromDate;

	@Column(name = "to_date", nullable = false)
	private LocalDate toDate;

	@Column(length = 500, nullable = false)
	private String reason;

	@Column(name = "status", nullable = false)
	private String status; // PENDING / APPROVED / REJECTED

	@Column(name = "applied_date", nullable = false)
	private LocalDate appliedDate;

}
