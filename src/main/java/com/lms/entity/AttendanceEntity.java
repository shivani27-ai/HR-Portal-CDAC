package com.lms.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data
@ToString
@AllArgsConstructor
@NoArgsConstructor

@Entity
@Table(name = "tab_attendance",schema="test" , uniqueConstraints =  
   {@UniqueConstraint(name = "uk_attendance_emp_date",columnNames = {"employee_id", "attendance_date"})})
public class AttendanceEntity {
	
	 	@Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    private Long id;

	 	@Column(name = "employee_id", nullable = false)
		private String employeeId;

	    @Column(name = "attendance_date", nullable = false)
	    private LocalDate attendanceDate;

	    @Column(name = "in_time")
	    private LocalDateTime inTime;

	    @Column(name = "out_time")
	    private LocalDateTime outTime;

}
