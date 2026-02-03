package com.lms.dto;

import java.time.LocalDate;

import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class LeaveRequestDto {
	
	private String leaveId;
	private String employeeId;
	private String leaveType;
	private LocalDate fromDate;
	private LocalDate toDate;
	private String reason;
	private String status;
	private LocalDate appliedDate;
	private String totalDays;
	

}
