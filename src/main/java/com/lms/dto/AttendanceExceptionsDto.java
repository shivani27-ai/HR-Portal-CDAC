package com.lms.dto;

import java.time.LocalDate;
import java.util.Date;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data
@ToString
@AllArgsConstructor
@NoArgsConstructor
public class AttendanceExceptionsDto {
	
	private String empId = "#"; 
	private String empName = "#";
	private Date attDate;
	private String issue= "#";

}
