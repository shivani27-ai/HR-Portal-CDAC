package com.lms.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.lms.entity.EmployeePersonalDetails;

import java.util.List;
import org.springframework.data.domain.Pageable;

@Repository
public interface EmployeePersonalDetailsRepository extends JpaRepository<EmployeePersonalDetails, String> {

	public EmployeePersonalDetails findByEmployeeIdOrPersonalEmail(String employeeId, String personalEmail);

	@Query("SELECT e.employeeId FROM EmployeePersonalDetails e ORDER BY e.employeeId DESC")
	public List<String> findLastEmployeeId(Pageable pageable);

	@Query("""
	        SELECT e FROM EmployeePersonalDetails e join EmployeeEmploymentDetails d ON e.employeeId = d.employeeId
	        WHERE (:keyword IS NULL OR
	               LOWER(e.employeeId) LIKE LOWER(CONCAT('%', :keyword, '%')) OR
	               LOWER(e.fullName) LIKE LOWER(CONCAT('%', :keyword, '%')))
	        AND (:department IS NULL OR :department = '' OR d.department = :department)
	        AND (:status IS NULL OR :status = '' OR e.status = :status)
	    """)
	public List<EmployeePersonalDetails> search(@Param("keyword") String keyword, 
												@Param("department") String department,
												@Param("status") String status);

}
