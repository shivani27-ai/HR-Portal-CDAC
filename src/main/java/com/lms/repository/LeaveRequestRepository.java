package com.lms.repository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.lms.dto.LeaveWiseCount;
import com.lms.entity.LeaveRequest;

public interface LeaveRequestRepository extends JpaRepository <LeaveRequest, String>{

	public List<LeaveRequest> findByEmployeeIdOrderByAppliedDateDesc(String employeeId);

	@Query(
		    value = """
		        SELECT *
		        FROM tab_leave
		        WHERE DATE(applied_date) = :date
		        """,
		    nativeQuery = true
		)
	public List<LeaveRequest> findLeavesByDate(@Param("date") LocalDate date);

	public LeaveRequest findByLeaveId(String employeeId);

	@Query("SELECT l.leaveId FROM LeaveRequest l ORDER BY l.leaveId DESC")
	public List<String> findLastLeaveId(Pageable pageable);
	
	
	@Query("""
	        SELECT l FROM LeaveRequest l JOIN EmployeePersonalDetails e ON l.employeeId = e.employeeId
	        WHERE (:keyword IS NULL OR
	               LOWER(e.employeeId) LIKE LOWER(CONCAT('%', :keyword, '%')) OR
	               LOWER(e.fullName) LIKE LOWER(CONCAT('%', :keyword, '%')))
	        AND (:leaveType IS NULL OR :leaveType = '' OR l.leaveType = :leaveType)
	        AND (:status IS NULL OR :status = '' OR l.status = :status)
	        ORDER BY l.appliedDate DESC
	    """)
	    List<LeaveRequest> search(@Param("keyword") String keyword,
	                              @Param("leaveType") String leaveType,
	                              @Param("status") String status);
	

	@Query("""
	        SELECT new com.lms.dto.LeaveWiseCount(
	            l.leaveType,
	            COUNT(l),
	            SUM(CASE WHEN l.status = 'PENDING' THEN 1 ELSE 0 END),
	            SUM(CASE WHEN l.status = 'APPROVED' THEN 1 ELSE 0 END),
	            SUM(CASE WHEN l.status = 'REJECTED' THEN 1 ELSE 0 END)
	        )
	        FROM LeaveRequest l
	        GROUP BY l.leaveType
	        ORDER BY l.leaveType
	    """) 
	public List<LeaveWiseCount> getLeaveWiseCountList();
	


}
