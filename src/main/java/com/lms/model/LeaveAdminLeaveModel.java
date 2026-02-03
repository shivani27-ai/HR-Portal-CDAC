package com.lms.model;

import java.time.LocalDate;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data
@ToString
@NoArgsConstructor
@AllArgsConstructor
public class LeaveAdminLeaveModel {
	
	private String leaveId;
	private String employeeId;
	private String employeeName;
	private String leaveType;
	private LocalDate fromDate;
	private LocalDate toDate;
	private String totalDays;
	private String status; 

}

