package com.lms.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.lms.entity.EmployeeBankDetails;

@Repository
public interface EmployeeBankDetailsRepository extends JpaRepository<EmployeeBankDetails, String> {

}
