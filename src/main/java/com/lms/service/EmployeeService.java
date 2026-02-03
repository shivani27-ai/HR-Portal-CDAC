package com.lms.service;

import java.util.Optional;

import com.lms.dto.EmployeeAddressDto;
import com.lms.dto.EmployeeEmergencyContactDto;
import com.lms.dto.EmployeeEmploymentDetailsDto;
import com.lms.dto.EmployeePersonalDetailsDto;
import com.lms.entity.EmployeePersonalDetails;
import com.lms.model.EmployeeProfileModel;
import com.lms.model.EmployeeRegistrationFormModel;

import jakarta.validation.Valid;


public interface EmployeeService {
	
	public Optional<EmployeePersonalDetails> findById(String employeeId);
	public EmployeeProfileModel getEmployeeProfile(String employeeId);
	public EmployeeRegistrationFormModel editEmployeeProfile(String employeeId);
	public void updatePersonalDetails(EmployeePersonalDetailsDto dto);
	public void updateEmploymentDetails(EmployeeEmploymentDetailsDto dto);
	public void updateAddressDetails(EmployeeAddressDto dto);
	public void updateEmergencyDetails(EmployeeEmergencyContactDto dto);
	public int markInTime(String employeeId);
	public int markOutTime(String employeeId);
	public boolean checkInTime(String employeeId);

}
