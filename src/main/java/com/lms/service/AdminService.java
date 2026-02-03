package com.lms.service;

import java.time.LocalDate;
import java.util.List;

import com.lms.dto.AttendanceDto;
import com.lms.dto.EmployeeAddressDto;
import com.lms.dto.EmployeeBankDetailsDto;
import com.lms.dto.EmployeeCredentialsDto;
import com.lms.dto.EmployeeEmergencyContactDto;
import com.lms.dto.EmployeeEmploymentDetailsDto;
import com.lms.dto.EmployeePersonalDetailsDto;
import com.lms.dto.LeaveRequestDto;
import com.lms.entity.AttendanceEntity;
import com.lms.entity.EmployeePersonalDetails;
import com.lms.entity.LeaveRequest;
import com.lms.model.EmployeeDirectoryModel;
import com.lms.model.EmployeeRegistrationFormModel;
import com.lms.model.LeaveAdminLeaveModel;

import jakarta.validation.Valid;



public interface AdminService {

	public List<EmployeePersonalDetails> listofAllEmployees();
	public void saveEmployee(EmployeeRegistrationFormModel model);
	public void updateEmploymentDetails(EmployeeEmploymentDetailsDto employmentDetailsDto);
	public void updateAddressDetails(EmployeeAddressDto employeeAddressDto);
	public void saveBankDetails(EmployeeBankDetailsDto bankDetailsDto);
	public void updateEmergencyDetails(EmployeeEmergencyContactDto emergencyDto);
	public void updateEmployeeCredentials(EmployeeCredentialsDto loginCredentialsDto);
	public List<EmployeeDirectoryModel> getEmployeeDirectoryList();
	public List<LeaveRequest> getAllPendingLeaveByEmployee();
	public List<LeaveRequest> getAllLeavesMarkedByToday(LocalDate now);
	public List<LeaveRequestDto> findApprovalQueueList();
	public List<LeaveAdminLeaveModel> getLeaveAdminLeaveList();
	public void approveleaveStatus(String leaveId);
	public void rejectLeaveByAdmin(String leaveId);
	public void deleteEmployeeFromDirectory(String employeeId);
	public void updatePersonalDetails(@Valid EmployeePersonalDetailsDto dto);
	public EmployeeRegistrationFormModel editEmployeeProfile(String employeeId);
	public LeaveRequestDto getLeaveById(String leaveId);
	public List<EmployeeDirectoryModel> searchEmployees(String keyword, String department, String status);
	public List<LeaveAdminLeaveModel> searchLeaves(String keyword, String leaveType, String status);
	public List<AttendanceDto> getAttendanceByEmployeeId(String employeeId);
}
