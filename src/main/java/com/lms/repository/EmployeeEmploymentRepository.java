package com.lms.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.lms.dto.DepartmentWiseHeadcount;
import com.lms.entity.EmployeeEmploymentDetails;

@Repository
public interface EmployeeEmploymentRepository extends JpaRepository<EmployeeEmploymentDetails, String> {

	@Query("""
	        SELECT new com.lms.dto.DepartmentWiseHeadcount(
	            e.department,
	            COUNT(e),
	            SUM(CASE WHEN emp.status = 'ACTIVE' THEN 1 ELSE 0 END),
	            SUM(CASE WHEN emp.status = 'INACTIVE' THEN 1 ELSE 0 END)
	        )
	        FROM EmployeeEmploymentDetails e
	        JOIN e.employee emp
	        GROUP BY e.department
	        ORDER BY e.department
	    """) 
	public List<DepartmentWiseHeadcount> getDepartmentWiseHeadcountList();

}
