package com.lms.dto;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

import lombok.Data;
import lombok.ToString;

@Data
@ToString
public class AttendanceDto {
	
	private String employeeId;
    private LocalDate attendanceDate;
    private LocalTime inTime;
    private LocalTime outTime;
    private String duration;

}
