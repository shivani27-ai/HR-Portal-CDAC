package com.lms.service;

import java.util.List;

import com.lms.dto.LeaveRequestDto;
import com.lms.entity.LeaveRequest;


public interface LeaveService {

	public List<LeaveRequestDto> findByEmployeeId(String employeeId);
	public boolean saveLeaveRequest(LeaveRequestDto leaveRequestDto);
	public List<LeaveRequest> getAllLeaveByEmployee(String employeeId);

}
