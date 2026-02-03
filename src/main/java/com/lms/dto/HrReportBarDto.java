package com.lms.dto;

import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class HrReportBarDto {
	
	private Integer  totalEmployees;
	private Integer  activeEmployees;
	private Integer  onLeaveToday;

}
