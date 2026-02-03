package com.lms.repository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.lms.dto.AttendanceExceptionsDto;
import com.lms.entity.AttendanceEntity;

@Repository
public interface AttendanceRepository extends JpaRepository<AttendanceEntity, Long>{

	public Optional<AttendanceEntity> findByEmployeeIdAndAttendanceDate(String employeeId, LocalDate today);
	public List<AttendanceEntity> findByEmployeeId(String employeeId);
	
	@Query("""
		    SELECT new com.lms.dto.AttendanceExceptionsDto(
		        a.employeeId,
		        e.fullName,
		        a.attendanceDate,
		        CASE
		            WHEN a.inTime > :officeInTime
		                 AND a.outTime < :officeOutTime
		            THEN 'Late Arrival / Leave Early'

		            WHEN a.inTime > :officeInTime
		            THEN 'Late Arrival'

		            WHEN a.outTime < :officeOutTime
		            THEN 'Leave Early'
		        END
		    )
		    FROM AttendanceEntity a
		    JOIN EmployeePersonalDetails e on a.employeeId = e.employeeId
		    WHERE a.attendanceDate >= :fromDate
		      AND (
		            a.inTime > :officeInTime
		         OR a.outTime < :officeOutTime
		      )
		    ORDER BY a.attendanceDate DESC
		""")
		List<AttendanceExceptionsDto> getAttendanceException(
		        @Param("fromDate") LocalDate fromDate,
		        @Param("officeInTime") LocalDateTime  officeInTime,
		        @Param("officeOutTime") LocalDateTime  officeOutTime
		);
	
	
	
	@Query(value = """
		    SELECT
		        a.employee_id AS empId,
		        e.full_name AS empName,
		        a.attendance_date AS attDate,
		        CASE
		            WHEN CAST(a.in_time AS TIME) > '10:00'
		             AND CAST(a.out_time AS TIME) < '18:00'
		            THEN 'Late Arrival / Leave Early'

		            WHEN CAST(a.in_time AS TIME) > '10:00'
		            THEN 'Late Arrival'

		            WHEN CAST(a.out_time AS TIME) < '18:00'
		            THEN 'Leave Early'
		        END AS issue
		    FROM tab_attendance a
		    JOIN tab_employee e ON a.employee_id = e.employee_id
		    WHERE a.attendance_date >= DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY)
		      AND (
		            CAST(a.in_time AS TIME) > '10:00'
		         OR CAST(a.out_time AS TIME) < '18:00'
		      )
		    ORDER BY a.attendance_date DESC
		""", nativeQuery = true)
	public List<Object[]> getAttendanceException();


}
